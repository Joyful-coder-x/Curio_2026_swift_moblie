import Foundation
import Security
import UIKit

@MainActor
final class CurioCloud {
    struct Photo: Decodable {
        let id: UUID
        let authorID: String
        let authorLabel: String
        let acceptedAt: Date
        let imagePath: String
        enum CodingKeys: String, CodingKey {
            case id, authorID = "author_id", authorLabel = "author_label"
            case acceptedAt = "accepted_at", imagePath = "image_path"
        }
    }

    struct Entry: Decodable {
        let id: String
        let creator: String
        let prompt: String
        let appearance: JournalAppearanceSnapshot
        let closesAt: Date
        let count: Int
        let member: Bool
        let following: Bool
        let cover: Photo
        enum CodingKeys: String, CodingKey {
            case id, creator, prompt, appearance, closesAt = "closes_at", count, member, following, cover
        }

        init(from decoder: Decoder) throws {
            let fields = try decoder.container(keyedBy: CodingKeys.self)
            id = try fields.decode(String.self, forKey: .id)
            creator = try fields.decode(String.self, forKey: .creator)
            prompt = try fields.decode(String.self, forKey: .prompt)
            appearance = (try? fields.decode(JournalAppearanceSnapshot.self, forKey: .appearance))
                ?? .compatibilityDefault
            closesAt = try fields.decode(Date.self, forKey: .closesAt)
            count = try fields.decode(Int.self, forKey: .count)
            member = try fields.decode(Bool.self, forKey: .member)
            following = try fields.decode(Bool.self, forKey: .following)
            cover = try fields.decode(Photo.self, forKey: .cover)
        }
    }

    struct Feed: Decodable {
        let viewer: String
        let entries: [Entry]
    }

    struct Element: Decodable {
        let payload: JournalMark
        let revision: Int
        let layerOrder: Int64?

        enum CodingKeys: String, CodingKey {
            case payload, revision, layerOrder = "layer_order"
        }
    }

    struct Interior: Decodable {
        let photos: [Photo]
        let elements: [Element]

        var orderedMarks: [JournalMark] {
            var marks = elements.enumerated().map { index, element in
                var mark = element.payload
                if mark.layerKey == nil {
                    mark.layerKey = JournalLayerOrder.legacy(element.layerOrder ?? Int64(index + 1))
                }
                return mark
            }
            let placed = Set(marks.filter(\.isPhotoLayer).map(\.id))
            for (index, photo) in photos.enumerated() where !placed.contains(photo.id) {
                var mark = JournalMark.photoLayer(id: photo.id, owner: photo.authorID)
                mark.layerKey = JournalLayerOrder.legacy(0) + [UInt8(index + 1)]
                marks.append(mark)
            }
            marks.sort(by: JournalLayerOrder.before)
            return marks
        }
    }

    private struct Session: Codable {
        let accessToken: String
        let refreshToken: String
        let expiresAt: TimeInterval
        enum CodingKeys: String, CodingKey {
            case accessToken = "access_token", refreshToken = "refresh_token", expiresAt = "expires_at"
        }
    }

#if DEBUG
    // Provision only on a paired test device. Never ship a roster in the app bundle.
    private struct Tester: Codable {
        let name: String
        let email: String
        let password: String
    }

    private var testerQuery: [String: Any] {
        var query = credential
        query[kSecAttrAccount as String] = "debug-testers"
        return query
    }

    private func testers() -> [Tester] {
        var query = testerQuery
        query[kSecReturnData as String] = true
        var item: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
              let data = item as? Data else { return [] }
        return (try? JSONDecoder().decode([Tester].self, from: data)) ?? []
    }

    private func saveTesters(_ entries: [Tester]) throws {
        let data = try JSONEncoder().encode(entries)
        let values: [String: Any] = [
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]
        var status = SecItemUpdate(testerQuery as CFDictionary, values as CFDictionary)
        if status == errSecItemNotFound {
            status = SecItemAdd(testerQuery.merging(values) { _, new in new } as CFDictionary, nil)
        }
        guard status == errSecSuccess, testers().map(\.name) == entries.map(\.name) else { throw URLError(.cannotWriteToFile) }
    }

    func prepareTesters() -> [String] {
        let input = URL.temporaryDirectory.appending(path: "curio-testers.json")
        if FileManager.default.fileExists(atPath: input.path) {
            defer { try? FileManager.default.removeItem(at: input) }
            guard let data = try? Data(contentsOf: input),
                  let entries = try? JSONDecoder().decode([Tester].self, from: data),
                  entries.map(\.name) == (1...10).map({ "tester\($0)" }),
                  Set(entries.map(\.email)).count == 10,
                  entries.allSatisfy({ !$0.password.isEmpty && $0.email.contains("@") }) else { return [] }
            guard (try? saveTesters(entries)) != nil else { return [] }
            // A non-sensitive receipt lets the paired developer verify import without reading Keychain data.
            try? Data("10".utf8).write(to: URL.temporaryDirectory.appending(path: "curio-testers.ready"))
        }
        return testers().map(\.name)
    }

    var currentTester: String? {
        guard let token = session?.accessToken, let claims = try? tokenClaims(token),
              let email = claims["email"] as? String else { return nil }
        return testers().first { $0.email.caseInsensitiveCompare(email) == .orderedSame }?.name
    }

    private struct TesterMismatch: LocalizedError {
        let name: String
        var errorDescription: String? { "Those credentials don’t match \(name). Your account hasn’t changed." }
    }

    func switchTester(to name: String, login: (email: String, password: String)? = nil) async throws {
        let previous = session?.accessToken
        if let login {
            let body = try JSONSerialization.data(withJSONObject: ["email": login.email, "password": login.password])
            let data = try await request("/auth/v1/token?grant_type=password", method: "POST", body: body)
            let next = try JSONDecoder().decode(Session.self, from: data)
            do {
                let profile = try await request("/rest/v1/rpc/curio_account_profile", method: "POST",
                                                body: Data("{}".utf8), token: next.accessToken)
                guard try JSONDecoder().decode(CurioAccountProfile.self, from: profile).name == name else {
                    throw TesterMismatch(name: name)
                }
                var entries = testers().filter { $0.name != name }
                entries.append(Tester(name: name, email: login.email, password: login.password))
                try saveTesters(entries)
                try persistSession(next)
            } catch {
                _ = try? await request("/auth/v1/logout?scope=local", method: "POST", token: next.accessToken)
                throw error
            }
        } else {
            try await signInSavedTester(name)
        }
        images.removeAllObjects()
        blockedSignIn = nil
        if let previous {
            _ = try? await request("/auth/v1/logout?scope=local", method: "POST", token: previous)
        }
    }

    private func signInSavedTester(_ name: String) async throws {
        guard let tester = testers().first(where: { $0.name == name }) else {
            throw URLError(.userAuthenticationRequired)
        }
        _ = try await authenticate(email: tester.email, password: tester.password, create: false)
    }
#endif

    private struct HTTPError: LocalizedError {
        let status: Int
        let body: Data
        let retryAfter: TimeInterval?
        var errorDescription: String? {
            let message = (try? JSONSerialization.jsonObject(with: body) as? [String: Any])?["message"] as? String
            if status == 429 { return "Curio Test is limiting sign-ins. It will retry automatically." }
            if let code = (try? JSONSerialization.jsonObject(with: body) as? [String: Any])?["error_code"] as? String {
                switch code {
                case "invalid_credentials": return "Check your email and password."
                case "email_not_confirmed": return "Confirm your email, then sign in."
                case "weak_password": return "Choose a stronger password."
                default: break
                }
            }
            switch message {
            case "journal_closed": return "This journal has closed."
            case "journal_full": return "The last spot has already been taken."
            case "revision_conflict": return "This item changed on another device. Try again."
            default: return "Curio Test could not complete the request (HTTP \(status))."
            }
        }
    }

    private let baseURL = URL(string: "https://tblnqmeofofpuargdjmh.supabase.co")!
    private let publishableKey = "sb_publishable_zDQ0JpPPygrupn3ONI7rcA_b80cuMrP"
    private let credential: [String: Any] = [
        kSecClass as String: kSecClassGenericPassword,
        kSecAttrService as String: "CurioSupabaseTest",
        kSecAttrAccount as String: "email-session"
    ]
    private var session: Session?
    private var signIn: Task<Session, Error>?
    private var blockedSignIn: (until: Date, error: HTTPError)?
    private let images = NSCache<NSString, NSData>()

    private struct FollowingDirectoryUnavailable: LocalizedError {
        var errorDescription: String? { "Following search is not available on this test server yet." }
    }

    func followingDirectory(_ query: String) async throws -> [CurioDirectoryEntry] {
        do {
            return try await rpc("curio_following_directory", ["term": query])
        } catch let error as HTTPError where error.status == 404 {
            throw FollowingDirectoryUnavailable()
        }
    }

    func setFollowing(_ id: String, enabled: Bool) async throws {
        let _: Bool = try await rpc("curio_set_following", ["target": id, "enabled": enabled])
    }

    func feed() async throws -> Feed {
        try await rpc("curio_phone_feed", [:])
    }

    func interior(_ journal: String) async throws -> Interior {
        try await rpc("curio_journal_interior", ["target": journal])
    }

    private func tokenClaims(_ token: String) throws -> [String: Any] {
        let jwt = token.split(separator: ".")
        guard jwt.count == 3 else { throw URLError(.userAuthenticationRequired) }
        let encoded = jwt[1].replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        let padded = encoded.padding(toLength: (encoded.count + 3) / 4 * 4, withPad: "=", startingAt: 0)
        guard let claims = Data(base64Encoded: padded),
              let fields = try JSONSerialization.jsonObject(with: claims) as? [String: Any] else {
            throw URLError(.userAuthenticationRequired)
        }
        return fields
    }

    func upload(_ data: Data) async throws -> String {
        let session = try await activeSession()
        let fields = try tokenClaims(session.accessToken)
        guard let subject = fields["sub"] as? String, let id = UUID(uuidString: subject) else {
            throw URLError(.userAuthenticationRequired)
        }
        let path = "\(id.uuidString.lowercased())/\(UUID().uuidString.lowercased()).jpg"
        _ = try await request("/storage/v1/object/curio-media/\(path)",
                              method: "POST", body: data, type: "image/jpeg", token: session.accessToken)
        return path
    }

    func image(_ path: String) async throws -> Data {
        if let cached = images.object(forKey: path as NSString) { return cached as Data }
        let token = try await activeSession().accessToken
        let data = try await request("/storage/v1/object/authenticated/curio-media/\(path)", token: token)
        guard UIImage(data: data)?.cgImage != nil else { throw URLError(.cannotDecodeContentData) }
        images.setObject(data as NSData, forKey: path as NSString, cost: data.count)
        return data
    }

    func publish(prompt: String, appearance: JournalAppearanceSnapshot, photo: String) async throws -> String {
        let theme = try JSONSerialization.jsonObject(with: JSONEncoder().encode(appearance))
        return try await rpc("curio_phone_publish", [
            "operation": UUID().uuidString, "question": prompt, "theme": theme, "photo": photo
        ])
    }

    func join(_ journal: String, photo: String) async throws {
        let _: UUID = try await rpc("curio_phone_join", [
            "target": journal, "operation": UUID().uuidString, "photo": photo
        ])
    }

    func edit(_ journal: String, mark: JournalMark, anchor: UUID, revision: Int, action: String) async throws -> Int {
        let kind: String
        switch mark.art {
        case .ink: kind = "stroke"
        case .block: kind = "shape"
        case .botanical, .sticker: kind = "sticker"
        case .note: kind = mark.isPhotoLayer ? "photo_presentation" : "text"
        }
        return try await rpc("curio_phone_edit", [
            "target": journal, "element": mark.id.uuidString, "anchor": anchor.uuidString,
            "element_kind": kind, "expected": revision,
            "mark": try JSONSerialization.jsonObject(with: JSONEncoder().encode(mark)), "action": action
        ])
    }

    private func rpc<T: Decodable>(_ name: String, _ fields: [String: Any]) async throws -> T {
        let token = try await activeSession().accessToken
        let data = try await request("/rest/v1/rpc/\(name)", method: "POST",
                                     body: JSONSerialization.data(withJSONObject: fields), token: token)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .custom { decoder in
            let value = try decoder.singleValueContainer().decode(String.self)
            let formatter = ISO8601DateFormatter()
            formatter.formatOptions.insert(.withFractionalSeconds)
            if let date = formatter.date(from: value) { return date }
            formatter.formatOptions.remove(.withFractionalSeconds)
            guard let date = formatter.date(from: value) else { throw URLError(.cannotParseResponse) }
            return date
        }
        return try decoder.decode(T.self, from: data)
    }

    private func restoreSession() {
        if session == nil {
            var result: CFTypeRef?
            var query = credential
            query[kSecReturnData as String] = true
            if SecItemCopyMatching(query as CFDictionary, &result) == errSecSuccess, let data = result as? Data {
                session = try? JSONDecoder().decode(Session.self, from: data)
            }
#if targetEnvironment(simulator)
            if session == nil, let data = UserDefaults.standard.data(forKey: "CurioSimulatorEmailSession") {
                session = try? JSONDecoder().decode(Session.self, from: data)
            }
#endif
        }
    }

    var hasEmailSession: Bool {
        restoreSession()
        return session != nil
    }

    func authenticate(email: String, password: String, create: Bool) async throws -> Bool {
        let body = try JSONSerialization.data(withJSONObject: ["email": email, "password": password])
        let data = try await request(create ? "/auth/v1/signup" : "/auth/v1/token?grant_type=password",
                                     method: "POST", body: body)
        if create, let response = try JSONSerialization.jsonObject(with: data) as? [String: Any],
           response["access_token"] == nil { return false }
        try persistSession(JSONDecoder().decode(Session.self, from: data))
        return true
    }

    func signOut() async throws {
        let token = session?.accessToken
        signIn?.cancel()
        signIn = nil
        blockedSignIn = nil
        try clearSession()
        if let token {
            _ = try? await request("/auth/v1/logout?scope=local", method: "POST", token: token)
        }
    }

    private func clearSession() throws {
        let status = SecItemDelete(credential as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else { throw URLError(.cannotWriteToFile) }
        session = nil
        images.removeAllObjects()
#if targetEnvironment(simulator)
        UserDefaults.standard.removeObject(forKey: "CurioSimulatorEmailSession")
#endif
    }

    func accountProfile() async throws -> CurioAccountProfile {
        try await rpc("curio_account_profile", [:])
    }

    func saveAccountProfile(name: String, avatar: Data?, replaceAvatar: Bool) async throws -> CurioAccountProfile {
        let encoded: Any = avatar.map { $0.base64EncodedString() as Any } ?? NSNull()
        return try await rpc("curio_update_account_profile",
                             ["username": name, "avatar": encoded, "replace_avatar": replaceAvatar])
    }

    private func activeSession() async throws -> Session {
        restoreSession()
        if let session, session.expiresAt > Date().timeIntervalSince1970 + 60 { return session }
        if let signIn { return try await signIn.value }
        if let blockedSignIn, blockedSignIn.until > Date() { throw blockedSignIn.error }

        guard let refreshToken = session?.refreshToken else { throw URLError(.userAuthenticationRequired) }
        let task = Task { () throws -> Session in
            let path = "/auth/v1/token?grant_type=refresh_token"
            let body = try JSONSerialization.data(withJSONObject: ["refresh_token": refreshToken])
            let data: Data
            do {
                data = try await request(path, method: "POST", body: body)
            } catch let error as HTTPError where error.status == 429 {
                blockedSignIn = (Date().addingTimeInterval(max(error.retryAfter ?? 120, 15)), error)
                throw error
            } catch let error as HTTPError where [400, 401].contains(error.status) {
                try Task.checkCancellation()
                try clearSession()
                throw error
            }
            let next = try JSONDecoder().decode(Session.self, from: data)
            try Task.checkCancellation()
            try persistSession(next)
            return next
        }
        signIn = task
        defer { signIn = nil }
        return try await task.value
    }

    private func persistSession(_ next: Session) throws {
        let dataToSave = try JSONEncoder().encode(next)
        let values = [kSecValueData as String: dataToSave]
        let update = SecItemUpdate(credential as CFDictionary, values as CFDictionary)
        let status: OSStatus
        if update == errSecItemNotFound {
            status = SecItemAdd(credential.merging(values) { _, new in new } as CFDictionary, nil)
        } else {
            status = update
        }
        if status != errSecSuccess {
#if targetEnvironment(simulator)
            // Unsigned simulator builds can lack a Keychain access group.
            UserDefaults.standard.set(dataToSave, forKey: "CurioSimulatorEmailSession")
#else
            throw URLError(.cannotWriteToFile)
#endif
        }
        session = next
    }

    private func request(
        _ path: String, method: String = "GET", body: Data? = nil,
        type: String = "application/json", token: String? = nil
    ) async throws -> Data {
        guard let url = URL(string: path, relativeTo: baseURL) else { throw URLError(.badURL) }
        var request = URLRequest(url: url, timeoutInterval: 15)
        request.httpMethod = method
        request.httpBody = body
        request.setValue(publishableKey, forHTTPHeaderField: "apikey")
        if let token { request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization") }
        if body != nil { request.setValue(type, forHTTPHeaderField: "Content-Type") }
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw URLError(.badServerResponse) }
        guard (200..<300).contains(http.statusCode) else {
            throw HTTPError(status: http.statusCode, body: data,
                            retryAfter: http.value(forHTTPHeaderField: "Retry-After").flatMap { TimeInterval($0) })
        }
        return data
    }
}
