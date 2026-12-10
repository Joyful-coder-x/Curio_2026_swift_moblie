import Foundation
import Observation
import SwiftUI

struct CurioUser: Identifiable, Hashable {
    let id: String
    let name: String
    let testRole: String
}

struct CurioAccountProfile: Decodable {
    let name: String
    let avatar: String?
}

struct CurioDirectoryEntry: Decodable, Identifiable {
    let id: String
    let name: String
    var following: Bool
}

struct CurioPhoto: Codable, Identifiable, Hashable {
    let id: UUID
    let userID: String
    let symbol: String
    let colorName: String
    let imageData: Data?
    let acceptedAt: Date

    init(
        id: UUID,
        userID: String,
        symbol: String,
        colorName: String,
        imageData: Data? = nil,
        acceptedAt: Date = Date()
    ) {
        self.id = id
        self.userID = userID
        self.symbol = symbol
        self.colorName = colorName
        self.imageData = imageData
        self.acceptedAt = acceptedAt
    }
}

struct CurioMessage: Codable, Identifiable, Hashable {
    let id: UUID
    let userID: String
    let body: String
    let sentAt: Date
}

struct CurioThread: Codable, Identifiable, Hashable {
    static let roundDuration: TimeInterval = 60 * 60

    static func deadlineProgress(expiresAt: Date, now: Date) -> Double {
        let fractionRemaining = expiresAt.timeIntervalSince(now) / roundDuration
        return 1 - min(1, max(0, fractionRemaining))
    }

    let id: String
    let creatorID: String
    var prompt: String
    var isPrivate: Bool
    var expiresAt: Date
    var photos: [CurioPhoto]
    var messages: [CurioMessage]
    var deliveredTo: Set<String>
    var appearance: JournalAppearanceSnapshot = .compatibilityDefault

    var isExpired: Bool { Date() >= expiresAt }
    var cloudMemberCount: Int? = nil
    var participantCount: Int { cloudMemberCount ?? photos.count }
    var isFull: Bool { participantCount >= 9 }
    var latestActivityAt: Date {
        max(photos.map(\.acceptedAt).max() ?? .distantPast, messages.map(\.sentAt).max() ?? .distantPast)
    }

    private enum CodingKeys: String, CodingKey {
        case id, creatorID, prompt, isPrivate, expiresAt, photos, messages, deliveredTo, appearance
    }

    init(
        id: String,
        creatorID: String,
        prompt: String,
        isPrivate: Bool,
        expiresAt: Date,
        photos: [CurioPhoto],
        messages: [CurioMessage],
        deliveredTo: Set<String>,
        appearance: JournalAppearanceSnapshot = .compatibilityDefault
    ) {
        self.id = id
        self.creatorID = creatorID
        self.prompt = prompt
        self.isPrivate = isPrivate
        self.expiresAt = expiresAt
        self.photos = photos
        self.messages = messages
        self.deliveredTo = deliveredTo
        self.appearance = appearance
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        creatorID = try container.decode(String.self, forKey: .creatorID)
        prompt = try container.decode(String.self, forKey: .prompt)
        isPrivate = try container.decode(Bool.self, forKey: .isPrivate)
        expiresAt = try container.decode(Date.self, forKey: .expiresAt)
        photos = try container.decode([CurioPhoto].self, forKey: .photos)
        messages = try container.decode([CurioMessage].self, forKey: .messages)
        deliveredTo = try container.decode(Set<String>.self, forKey: .deliveredTo)
        appearance = try container.decodeIfPresent(JournalAppearanceSnapshot.self, forKey: .appearance) ?? .compatibilityDefault
    }
}

enum CurioRoute: Hashable {
    case mine
    case create
    case join(String)
    case thread(String)
    case journal(String)
}

enum MineFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case created = "Created"
    case joined = "Joined"

    var id: Self { self }
}

enum DiscoverFilter: String, CaseIterable, Identifiable {
    case random = "Random"
    case following = "Following"

    var id: Self { self }

    var localizedTitle: LocalizedStringKey {
        switch self {
        case .random: "Discover"
        case .following: "Following"
        }
    }
}

@MainActor
@Observable
final class CurioStore {
    static let users = [
        CurioUser(id: "A", name: "Maya", testRole: "Create"),
        CurioUser(id: "B", name: "Jun", testRole: "Saved journal"),
        CurioUser(id: "C", name: "Rea", testRole: "Join invitation"),
        CurioUser(id: "D", name: "Leo", testRole: "Member chat"),
        CurioUser(id: "E", name: "Eli", testRole: "Near deadline"),
        CurioUser(id: "F", name: "Sam", testRole: "Full thread"),
        CurioUser(id: "G", name: "Iris", testRole: "Empty inbox / visitor"),
        CurioUser(id: "H", name: "Uma", testRole: "Private follower"),
        CurioUser(id: "I", name: "Nora", testRole: "Ninth-slot race"),
        CurioUser(id: "J", name: "Kaia", testRole: "Invite-link access")
    ]

    var selectedUserID = "B"
    var discoverFilter: DiscoverFilter = .random
    var mineFilter: MineFilter = .all
    var path: [CurioRoute] = []
    var threads: [CurioThread]
    var notice: String?
    private struct JournalActivityRead: Codable, Equatable {
        let participantCount: Int
        let latestActivity: Date
    }

    private static let activityReadsKey = "curio-journal-activity-reads"
    private var activityReads: [String: [String: JournalActivityRead]] = {
        guard let data = UserDefaults.standard.data(forKey: activityReadsKey) else { return [:] }
        return (try? JSONDecoder().decode([String: [String: JournalActivityRead]].self, from: data)) ?? [:]
    }()
    private var confirmedMarks: [String: [JournalMark]]
    private var pendingStickerMoves: [String: [UUID: (token: UUID, mark: JournalMark)]] = [:]

    var journalMarks: [String: [JournalMark]] {
        var displayed = confirmedMarks
        for (threadID, moves) in pendingStickerMoves {
            displayed[threadID] = confirmedMarks[threadID]?.map { moves[$0.id]?.mark ?? $0 }
        }
        return displayed
    }

    private let cloud: CurioCloud?
    private var cloudNames: [String: String] = [:]
    private var cloudFollowing: Set<String> = []
    private var cloudDirectoryFollows: Set<String> = []
    private var cloudFollowOverrides: [String: Bool] = [:]
    private var localFollowOverrides = UserDefaults.standard.dictionary(forKey: "curio-demo-follows") as? [String: [String]] ?? [:]
    private var revisions: [String: [UUID: Int]] = [:]
    private var refreshing = false
    private(set) var syncFailed = false
    private var syncGeneration = 0
    private var pendingEdits = 0
    private var editQueue: Task<Void, Never>?
    private(set) var cloudOnline = false
    private(set) var submitting = false
    var usesCloud: Bool { cloud != nil }
    private(set) var emailSignedIn = false
    private(set) var accountProfile: CurioAccountProfile?
    private(set) var accountChanging = false

    func authenticate(email: String, password: String, create: Bool) async throws -> Bool {
        guard let cloud else { return false }
        let signedIn = try await cloud.authenticate(email: email, password: password, create: create)
        emailSignedIn = signedIn
        return signedIn
    }

    func signOut() async {
        guard let cloud, !accountChanging else { return }
        accountChanging = true
        defer { accountChanging = false }
        await editQueue?.value
        while submitting { try? await Task.sleep(for: .milliseconds(50)) }
        do { try await cloud.signOut() } catch {
            notice = error.localizedDescription
            return
        }
        syncGeneration += 1
        emailSignedIn = false
        accountProfile = nil
        threads = []
        confirmedMarks = [:]
        revisions = [:]
        cloudNames = [:]
        cloudFollowing = []
        cloudDirectoryFollows = []
        cloudFollowOverrides = [:]
        cardEntries = [:]
        feedSeed = UUID()
        openedDetail = nil
        cloudMembership = []
        cloudOnline = false
        syncFailed = false
        selectedUserID = ""
        discoverFilter = .random
        mineFilter = .all
        path = []
    }

    func loadAccountProfile() async throws {
        guard let cloud else { return }
        let profile = try await cloud.accountProfile()
        try Task.checkCancellation()
        accountProfile = profile
    }

    func saveAccountProfile(name: String, avatar: Data?, replaceAvatar: Bool) async throws {
        guard let cloud else { return }
        accountProfile = try await cloud.saveAccountProfile(name: name, avatar: avatar, replaceAvatar: replaceAvatar)
    }

    init() {
        let demo = ProcessInfo.processInfo.arguments.contains("-CurioLocalDemo")
            || ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
        cloud = demo ? nil : CurioCloud()
        emailSignedIn = cloud?.hasEmailSession ?? false
        threads = demo ? (Self.readThreads() ?? Self.fixtures()) : []
        confirmedMarks = demo ? Self.readMarks() : [:]
    }

    func requireFreshLaunch() {
        syncGeneration += 1
        cloudOnline = false
        openedDetail = nil
        syncFailed = false
    }

    func pollCloud() async {
        guard usesCloud, emailSignedIn, !accountChanging else { return }
        while !Task.isCancelled && emailSignedIn && !accountChanging {
            await refreshCloud()
            if !Task.isCancelled, cloud?.hasEmailSession == false {
                await signOut()
                return
            }
            try? await Task.sleep(for: .seconds(3))
        }
    }

    private func refreshCloud() async {
        guard let cloud, emailSignedIn, !accountChanging, !refreshing else { return }
        refreshing = true
        let generation = syncGeneration
        defer { refreshing = false }
        do {
            let feed = try await cloud.feed(seed: feedSeed, section: "home", cursor: nil,
                                            retained: cloudOnline ? Array(cardEntries.keys) : [])
            guard generation == syncGeneration, !Task.isCancelled else { return }
            let ready = loadedImages()
            let cards = feed.entries.map { summary($0, images: ready) }
            // Fetch only the first shelf viewport and discovery rows before presenting.
            let ongoingIDs = Set(feed.entries.filter { $0.shelf == "ongoing" }.map(\.id))
            let ongoing = cards.filter { ongoingIDs.contains($0.id) }.sorted { $0.latestActivityAt > $1.latestActivityAt }
            let priority = Set(ongoing.prefix(4).map(\.id) +
                feed.entries.filter { $0.shelf == "discovery" }.prefix(6).map(\.id))
            let required = feed.entries.filter { priority.contains($0.id) }.flatMap(\.photos)
            let images = try await coverImages(required, existing: ready)
            guard generation == syncGeneration, !Task.isCancelled, pendingEdits == 0 else { return }
            let currentImages = loadedImages().merging(images) { current, _ in current }
            selectedUserID = feed.viewer
            cardEntries = Dictionary(uniqueKeysWithValues: feed.entries.map { ($0.id, $0) })
            threads = feed.entries.map { summary($0, images: currentImages) }
            updateRelationships(feed.entries)
            moreDiscovery = feed.moreDiscovery
            moreArchive = feed.moreArchive
            rememberInitialCloudActivity(in: threads)
            cloudOnline = true
            syncFailed = false
            if let id = detailOnScreen, openedDetail == id, thread(id: id)?.isExpired == false {
                try await readDetail(id, generation: generation)
            }
        } catch {
            guard !Task.isCancelled else { return }
            guard generation == syncGeneration else { return }
            syncFailed = true
            cloudOnline = false
        }
    }

    private var cardEntries: [String: CurioCloud.Entry] = [:]
    private var feedSeed = UUID()
    private(set) var moreDiscovery = false
    private(set) var moreArchive = false
    private(set) var openedDetail: String?
    private var detailOnScreen: String? {
        switch path.last {
        case .thread(let id), .journal(let id): return cloudMembership.contains(id) ? id : nil
        default: return nil
        }
    }

    private func loadedImages() -> [UUID: Data] {
        Dictionary(uniqueKeysWithValues: threads.flatMap(\.photos).compactMap { photo in
            photo.imageData.map { (photo.id, $0) }
        })
    }

    private func summary(_ entry: CurioCloud.Entry, images: [UUID: Data]) -> CurioThread {
        let photos = entry.photos.map { photo in
            CurioPhoto(id: photo.id, userID: photo.authorID, symbol: "photo", colorName: "paper",
                       imageData: images[photo.id], acceptedAt: photo.acceptedAt)
        }
        var result = CurioThread(id: entry.id, creatorID: entry.creator, prompt: entry.prompt,
                                 isPrivate: false, expiresAt: entry.closesAt, photos: photos,
                                 messages: [], deliveredTo: [], appearance: entry.appearance)
        result.cloudMemberCount = entry.count
        return result
    }

    private func updateRelationships(_ entries: [CurioCloud.Entry]) {
        cloudMembership = Set(entries.filter(\.member).map(\.id))
        cloudFollowing = Set(entries.filter(\.following).map(\.creator))
        for photo in entries.flatMap(\.photos) { cloudNames[photo.authorID] = photo.authorLabel }
    }

    private func coverImages(_ photos: [CurioCloud.Photo], existing: [UUID: Data]) async throws -> [UUID: Data] {
        guard let cloud else { return [:] }
        let missing = photos.filter { existing[$0.id] == nil }
        var images = existing
        try await withThrowingTaskGroup(of: (UUID, Data).self) { group in
            for (index, photo) in missing.enumerated() {
                if index >= 6, let (id, data) = try await group.next() {
                    images[id] = data
                }
                group.addTask {
                    try Task.checkCancellation()
                    let data = try await cloud.image(photo.thumbnailPath ?? photo.imagePath)
                    return (photo.id, data)
                }
            }
            for try await (id, data) in group {
                images[id] = data
            }
        }
        return images
    }

    func loadCard(_ id: String) async {
        guard let entry = cardEntries[id], thread(id: id)?.photos.contains(where: { $0.imageData == nil }) == true else { return }
        do {
            let images = try await coverImages(entry.photos, existing: loadedImages())
            guard !Task.isCancelled, cardEntries[id]?.photos.map(\.id) == entry.photos.map(\.id),
                  let index = threads.firstIndex(where: { $0.id == id }) else { return }
            threads[index] = summary(entry, images: images)
        } catch {
            // The visible card retries without replacing the rest of the feed.
            return
        }
    }

    private var pagingShelves: Set<String> = []

    func nextPage(_ shelf: String) async {
        guard pagingShelves.insert(shelf).inserted else { return }
        defer { pagingShelves.remove(shelf) }
        while refreshing && !Task.isCancelled { try? await Task.sleep(for: .milliseconds(40)) }
        guard !Task.isCancelled, let cloud, cloudOnline,
              shelf == "archive" ? moreArchive : moreDiscovery,
              let cursor = cardEntries.values.filter({ $0.shelf == shelf }).map(\.key).min() else { return }
        refreshing = true
        defer { refreshing = false }
        let generation = syncGeneration
        do {
            let page = try await cloud.feed(seed: feedSeed, section: shelf, cursor: cursor, retained: [])
            guard !Task.isCancelled, page.viewer == selectedUserID, generation == syncGeneration else { return }
            let images = loadedImages()
            for entry in page.entries where cardEntries[entry.id] == nil {
                cardEntries[entry.id] = entry
                threads.append(summary(entry, images: images))
            }
            updateRelationships(Array(cardEntries.values))
            if shelf == "archive" { moreArchive = page.moreArchive } else { moreDiscovery = page.moreDiscovery }
        } catch { if !Task.isCancelled { notice = error.localizedDescription } }
    }

    func openDetail(_ id: String) async {
        guard usesCloud else { return }
        while !Task.isCancelled && detailOnScreen == id && openedDetail != id {
            do {
                try await readDetail(id, generation: syncGeneration)
            } catch {
                if Task.isCancelled { return }
            }
            if openedDetail != id { try? await Task.sleep(for: .seconds(2)) }
        }
    }

    private func readDetail(_ id: String, generation: Int) async throws {
        guard let cloud, detailOnScreen == id else { return }
        let interior = try await cloud.interior(id)
        let images = try await coverImages(interior.photos, existing: [:])
        guard !Task.isCancelled, pendingEdits == 0, generation == syncGeneration, detailOnScreen == id,
              let index = threads.firstIndex(where: { $0.id == id }) else { return }
        threads[index].photos = interior.photos.map { photo in
            CurioPhoto(id: photo.id, userID: photo.authorID, symbol: "photo", colorName: "paper",
                       imageData: images[photo.id], acceptedAt: photo.acceptedAt)
        }
        threads[index].cloudMemberCount = interior.photos.count
        confirmedMarks[id] = interior.elements.map(\.payload)
        revisions[id] = Dictionary(uniqueKeysWithValues: interior.elements.map { ($0.payload.id, $0.revision) })
        openedDetail = id
    }

    private var cloudMembership: Set<String> = []

    private func submitCloud(prompt: String?, journal: String?, image: Data?,
                             appearance: JournalAppearanceSnapshot) {
        guard let cloud, !submitting, let image else { return }
        submitting = true
        Task {
            defer { submitting = false }
            do {
                let path = try await cloud.upload(image)
                let id: String
                if let journal {
                    try await cloud.join(journal, photo: path)
                    id = journal
                } else {
                    id = try await cloud.publish(prompt: prompt ?? "", appearance: appearance, photo: path)
                }
                syncGeneration += 1
                while refreshing && !Task.isCancelled {
                    try? await Task.sleep(for: .milliseconds(50))
                }
                self.path = [.thread(id)]
                await refreshCloud()
            } catch {
                notice = error.localizedDescription
            }
        }
    }

    private func editCloud(_ mark: JournalMark, threadID: String, action: String) {
        guard let cloud, cloudOnline, let thread = thread(id: threadID),
              let anchor = thread.photos.first(where: { $0.userID == mark.photoOwner })?.id,
              mark.author == selectedUserID, !thread.isExpired else { return }
        let token = UUID()
        if action == "save", confirmedMarks[threadID]?.contains(where: { $0.id == mark.id }) == true {
            switch mark.art {
            case .sticker, .botanical:
                pendingStickerMoves[threadID, default: [:]][mark.id] = (token, mark)
            default:
                break
            }
        }
        let previous = editQueue
        pendingEdits += 1
        syncGeneration += 1
        editQueue = Task {
            await previous?.value
            defer {
                if pendingStickerMoves[threadID]?[mark.id]?.token == token {
                    pendingStickerMoves[threadID]?.removeValue(forKey: mark.id)
                    if pendingStickerMoves[threadID]?.isEmpty == true {
                        pendingStickerMoves.removeValue(forKey: threadID)
                    }
                }
                pendingEdits -= 1
                syncGeneration += 1
            }
            do {
                let revision = revisions[threadID]?[mark.id] ?? 0
                let next = try await cloud.edit(threadID, mark: mark, anchor: anchor,
                                                revision: revision, action: action)
                revisions[threadID, default: [:]][mark.id] = next
                var marks = confirmedMarks[threadID, default: []]
                let existing = marks.firstIndex(where: { $0.id == mark.id })
                if let existing { marks.remove(at: existing) }
                switch action {
                case "delete": break
                case "back": marks.insert(mark, at: 0)
                case "front": marks.append(mark)
                default: marks.insert(mark, at: existing ?? marks.endIndex)
                }
                confirmedMarks[threadID] = marks
            } catch {
                notice = error.localizedDescription
            }
        }
    }

    private static var marksFile: URL {
        URL.applicationSupportDirectory.appending(path: "curio-demo-art-v1.json")
    }

    private static var threadsFile: URL {
        URL.applicationSupportDirectory.appending(path: "curio-round2-threads-v1.json")
    }

    private static func readThreads() -> [CurioThread]? {
        guard let data = try? Data(contentsOf: threadsFile) else { return nil }
        return try? JSONDecoder().decode([CurioThread].self, from: data)
    }

    private static func writeThreads(_ threads: [CurioThread]) throws {
        try FileManager.default.createDirectory(at: threadsFile.deletingLastPathComponent(), withIntermediateDirectories: true)
        try JSONEncoder().encode(threads).write(to: threadsFile, options: .atomic)
    }

    private static func readMarks() -> [String: [JournalMark]] {
        guard let data = try? Data(contentsOf: marksFile) else { return [:] }
        return (try? JSONDecoder().decode([String: [JournalMark]].self, from: data)) ?? [:]
    }

    func saveMark(_ mark: JournalMark, threadID: String) {
        if usesCloud {
            editCloud(mark, threadID: threadID, action: "save")
            return
        }
        guard let thread = thread(id: threadID), !thread.isExpired, isMember(of: thread),
              mark.author == selectedUserID, thread.photos.contains(where: { $0.userID == mark.photoOwner }) else { return }
        var marks = journalMarks[threadID] ?? []
        if let index = marks.firstIndex(where: { $0.id == mark.id }) {
            guard marks[index].author == selectedUserID, marks[index].photoOwner == mark.photoOwner else { return }
            marks[index] = mark
        } else {
            marks.append(mark)
        }
        var updated = journalMarks
        updated[threadID] = marks
        do {
            try FileManager.default.createDirectory(at: Self.marksFile.deletingLastPathComponent(), withIntermediateDirectories: true)
            try JSONEncoder().encode(updated).write(to: Self.marksFile, options: .atomic)
            confirmedMarks = updated
        } catch {
            notice = "Could not save this drawing on this device."
        }
    }

    func journalLayers(for thread: CurioThread) -> [JournalMark] {
        let marks = journalMarks[thread.id, default: []]
        let placedPhotoIDs = Set(marks.filter(\.isPhotoLayer).map(\.id))
        let unplacedPhotos = thread.photos.filter { !placedPhotoIDs.contains($0.id) }
        let layers = marks.filter { !$0.isTitleColor && (!$0.isPhotoProperty || $0.isPhotoLayer) }
        let defaultPhotos = unplacedPhotos.map(JournalMark.photoLayer)
        // Older journals rendered photo-local decorations below all page decorations.
        if placedPhotoIDs.isEmpty {
            return defaultPhotos + layers.filter { $0.usesPageCoordinates != true }
                + layers.filter { $0.usesPageCoordinates == true }
        }
        return defaultPhotos + layers
    }

    func moveOwnPhotoLayer(threadID: String, forward: Bool) {
        guard !usesCloud else { return }
        guard let thread = thread(id: threadID), !thread.isExpired,
              let photo = thread.photos.first(where: { $0.userID == selectedUserID }) else { return }
        var layers = journalLayers(for: thread)
        guard let index = layers.firstIndex(where: { $0.id == photo.id }) else { return }
        let destination = index + (forward ? 1 : -1)
        guard layers.indices.contains(destination) else { return }
        layers.swapAt(index, destination)

        let photoProperties = journalMarks[threadID, default: []].filter {
            $0.isTitleColor || ($0.isPhotoProperty && !$0.isPhotoLayer)
        }
        writeUpdatedMarks(photoProperties + layers, threadID: threadID)
    }

    func deleteMark(id: UUID, threadID: String) {
        if usesCloud {
            if let mark = journalMarks[threadID]?.first(where: { $0.id == id }) {
                editCloud(mark, threadID: threadID, action: "delete")
            }
            return
        }
        mutateOwnedMark(id: id, threadID: threadID) { marks, index in
            marks.remove(at: index)
        }
    }

    func moveMarkToFront(id: UUID, threadID: String) {
        if usesCloud {
            if let mark = journalMarks[threadID]?.first(where: { $0.id == id }) {
                editCloud(mark, threadID: threadID, action: "front")
            }
            return
        }
        mutateOwnedMark(id: id, threadID: threadID) { marks, index in
            marks.append(marks.remove(at: index))
        }
    }

    func sendMarkToBack(id: UUID, threadID: String) {
        if usesCloud {
            if let mark = journalMarks[threadID]?.first(where: { $0.id == id }) {
                editCloud(mark, threadID: threadID, action: "back")
            }
            return
        }
        mutateOwnedMark(id: id, threadID: threadID) { marks, index in
            marks.insert(marks.remove(at: index), at: 0)
        }
    }

    private func mutateOwnedMark(
        id: UUID,
        threadID: String,
        mutation: (inout [JournalMark], Int) -> Void
    ) {
        guard let thread = thread(id: threadID), !thread.isExpired, isMember(of: thread),
              var marks = journalMarks[threadID],
              let index = marks.firstIndex(where: { $0.id == id }),
              marks[index].author == selectedUserID else { return }
        mutation(&marks, index)
        writeUpdatedMarks(marks, threadID: threadID)
    }

    private func writeUpdatedMarks(_ marks: [JournalMark], threadID: String) {
        var updated = journalMarks
        updated[threadID] = marks
        do {
            try FileManager.default.createDirectory(at: Self.marksFile.deletingLastPathComponent(), withIntermediateDirectories: true)
            try JSONEncoder().encode(updated).write(to: Self.marksFile, options: .atomic)
            confirmedMarks = updated
        } catch {
            notice = "Could not update this journal object on this device."
        }
    }


    private let followingByUser: [String: Set<String>] = [
        "A": ["D", "I"],
        "B": ["A"],
        "C": ["A", "F"],
        "D": ["C"],
        "E": ["B", "J"],
        "F": ["E"],
        "G": ["A", "H"],
        "H": ["G"],
        "I": ["A", "D"],
        "J": ["E"]
    ]

    var selectedUser: CurioUser {
        if usesCloud {
            return CurioUser(id: selectedUserID, name: accountProfile?.name ?? name(for: selectedUserID), testRole: "Cloud")
        }
        return Self.users.first { $0.id == selectedUserID } ?? Self.users[0]
    }

    func name(for userID: String) -> String {
        if usesCloud && userID == selectedUserID, let accountProfile { return accountProfile.name }
        if usesCloud { return cloudNames[userID] ?? (cloudOnline ? "Curio tester" : "Connecting…") }
        return Self.users.first { $0.id == userID }?.name ?? userID
    }

    var journalDeadlineUpdates: [Date] {
        let now = Date()
        return [now] + Set(threads.map(\.expiresAt).filter { $0 > now }).sorted()
    }

    func discoverThreads(at now: Date = .now) -> [CurioThread] {
        let eligible = threads.filter { thread in
            guard thread.expiresAt > now, !thread.isFull, !isMember(of: thread) else { return false }
            return discoverFilter == .random || followingUserIDs.contains(thread.creatorID)
        }
        if usesCloud { return eligible.sorted { (cardEntries[$0.id]?.key ?? "") > (cardEntries[$1.id]?.key ?? "") } }
        return eligible.sorted { $0.latestActivityAt > $1.latestActivityAt }
    }

    var followingUserIDs: Set<String> {
        if usesCloud {
            let known = cloudFollowing.union(cloudDirectoryFollows)
            return known.subtracting(cloudFollowOverrides.filter { !$0.value }.keys)
                .union(cloudFollowOverrides.filter(\.value).keys)
        }
        if let saved = localFollowOverrides[selectedUserID] { return Set(saved) }
        return followingByUser[selectedUserID] ?? []
    }

    func followingDirectory(query: String) async throws -> [CurioDirectoryEntry] {
        let query = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if let cloud {
            let entries = try await cloud.followingDirectory(query)
            try Task.checkCancellation()
            if query.isEmpty { cloudDirectoryFollows = Set(entries.map(\.id)) }
            return entries
        }
        return Self.users.filter { user in
            guard user.id != selectedUserID else { return false }
            if query.isEmpty { return followingUserIDs.contains(user.id) }
            return user.id.caseInsensitiveCompare(query) == .orderedSame || user.name.localizedCaseInsensitiveContains(query)
        }.map { CurioDirectoryEntry(id: $0.id, name: $0.name, following: followingUserIDs.contains($0.id)) }
    }

    func setFollowing(_ id: String, enabled: Bool) async throws {
        guard id != selectedUserID else { return }
        if let cloud {
            try await cloud.setFollowing(id, enabled: enabled)
            cloudFollowOverrides[id] = enabled
        } else {
            guard Self.users.contains(where: { $0.id == id }) else { return }
            var ids = followingUserIDs
            if enabled { ids.insert(id) } else { ids.remove(id) }
            localFollowOverrides[selectedUserID] = ids.sorted()
            UserDefaults.standard.set(localFollowOverrides, forKey: "curio-demo-follows")
        }
    }

    func ongoingThreads(at now: Date = .now) -> [CurioThread] {
        threads.filter { $0.expiresAt > now && isMember(of: $0) }
            .sorted {
                if $0.latestActivityAt != $1.latestActivityAt { return $0.latestActivityAt > $1.latestActivityAt }
                return $0.expiresAt < $1.expiresAt
            }
    }

    func hasNewJournalActivity(_ thread: CurioThread) -> Bool {
        guard isMember(of: thread) else { return false }
        let seen = activityReads[selectedUserID]?[thread.id]
        if usesCloud {
            // The feed includes a participant total even when it only has the cover photo.
            let ownPosition = thread.photos.firstIndex { $0.userID == selectedUserID }.map { $0 + 1 }
            return thread.participantCount > (seen?.participantCount ?? ownPosition ?? thread.participantCount)
        }
        let joined = thread.photos.first { $0.userID == selectedUserID }?.acceptedAt ?? .distantFuture
        return thread.latestActivityAt > max(joined, seen?.latestActivity ?? .distantPast)
    }

    func markJournalActivitySeen(_ thread: CurioThread) {
        guard isMember(of: thread), !selectedUserID.isEmpty else { return }
        let old = activityReads[selectedUserID]?[thread.id]
        let read = JournalActivityRead(
            participantCount: max(thread.participantCount, old?.participantCount ?? 0),
            latestActivity: max(thread.latestActivityAt, old?.latestActivity ?? .distantPast)
        )
        guard old != read else { return }
        activityReads[selectedUserID, default: [:]][thread.id] = read
        persistJournalActivityReads()
    }

    private func rememberInitialCloudActivity(in threads: [CurioThread]) {
        guard !selectedUserID.isEmpty else { return }
        var reads = activityReads[selectedUserID] ?? [:]
        let count = reads.count
        for thread in threads where reads[thread.id] == nil && isMember(of: thread) {
            // For a cover-only member feed, use the first available count until we know their join position.
            guard !thread.photos.contains(where: { $0.userID == selectedUserID }) else { continue }
            reads[thread.id] = JournalActivityRead(participantCount: thread.participantCount,
                                                  latestActivity: thread.latestActivityAt)
        }
        guard reads.count != count else { return }
        activityReads[selectedUserID] = reads
        persistJournalActivityReads()
    }

    private func persistJournalActivityReads() {
        if let data = try? JSONEncoder().encode(activityReads) {
            UserDefaults.standard.set(data, forKey: Self.activityReadsKey)
        }
    }

    func mineThreads(saved: Bool, at now: Date = .now) -> [CurioThread] {
        threads.filter { thread in
            guard isMember(of: thread), (thread.expiresAt <= now) == saved else { return false }
            switch mineFilter {
            case .all: return true
            case .created: return thread.creatorID == selectedUserID
            case .joined: return thread.creatorID != selectedUserID
            }
        }
        .sorted { saved ? $0.expiresAt > $1.expiresAt : $0.expiresAt < $1.expiresAt }
    }

    func thread(id: String) -> CurioThread? {
        threads.first { $0.id == id }
    }

    func open(_ thread: CurioThread) {
        openedDetail = nil
        path.append(thread.isExpired ? .journal(thread.id) : .thread(thread.id))
    }

    func isMember(of thread: CurioThread) -> Bool {
        usesCloud ? cloudMembership.contains(thread.id) : thread.photos.contains { $0.userID == selectedUserID }
    }

    func switchAccount(to userID: String) {
        selectedUserID = userID
        discoverFilter = .random
        mineFilter = .all
        path.removeAll()
        notice = "Signed in locally as \(selectedUser.name)."
    }

    func publish(
        prompt: String,
        isPrivate: Bool,
        symbol: String,
        colorName: String,
        imageData: Data?,
        appearance: JournalAppearanceSnapshot = .compatibilityDefault
    ) {
        if usesCloud {
            submitCloud(prompt: prompt, journal: nil, image: imageData, appearance: appearance)
            return
        }
        let id = String(UUID().uuidString.prefix(8))
        let recipients = Set(Self.users.map(\.id).filter { $0 != selectedUserID })
        let thread = CurioThread(
            id: id,
            creatorID: selectedUserID,
            prompt: prompt.trimmingCharacters(in: .whitespacesAndNewlines),
            isPrivate: isPrivate,
            expiresAt: Date().addingTimeInterval(CurioThread.roundDuration),
            photos: [CurioPhoto(id: UUID(), userID: selectedUserID, symbol: symbol, colorName: colorName, imageData: imageData)],
            messages: [],
            deliveredTo: isPrivate ? [] : recipients,
            appearance: appearance
        )
        var updated = threads
        updated.insert(thread, at: 0)
        do {
            try Self.writeThreads(updated)
            threads = updated
            path = [.thread(id)]
        } catch {
            notice = "Could not save this journal on this device. Nothing was published."
        }
    }

    func join(threadID: String, symbol: String, colorName: String, imageData: Data?) {
        if usesCloud {
            submitCloud(prompt: nil, journal: threadID, image: imageData, appearance: .compatibilityDefault)
            return
        }
        guard let index = threads.firstIndex(where: { $0.id == threadID }),
              !threads[index].isExpired,
              !threads[index].isFull,
              !isMember(of: threads[index]) else {
            notice = "Joining is no longer available. Your photo was not submitted."
            return
        }
        var updated = threads
        updated[index].photos.append(
            CurioPhoto(id: UUID(), userID: selectedUserID, symbol: symbol, colorName: colorName, imageData: imageData)
        )
        do {
            try Self.writeThreads(updated)
            threads = updated
            path = [.thread(threadID)]
        } catch {
            notice = "Could not save your photo on this device. You were not added."
        }
    }

    func sendMessage(_ body: String, threadID: String) {
        guard !usesCloud else { return }
        let cleaned = body.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleaned.isEmpty,
              let index = threads.firstIndex(where: { $0.id == threadID }),
              isMember(of: threads[index]),
              !threads[index].isExpired else { return }
        threads[index].messages.append(
            CurioMessage(id: UUID(), userID: selectedUserID, body: cleaned, sentAt: Date())
        )
    }

    func advanceDemoClock() {
        var updated = threads
        for index in updated.indices where !updated[index].isExpired {
            updated[index].expiresAt = Date().addingTimeInterval(-1)
        }
        do {
            try Self.writeThreads(updated)
            threads = updated
        } catch {
            notice = "Could not save the demo clock change."
            return
        }
        path = [.mine]
        notice = "Demo clock advanced. Active threads are now saved journals."
    }

    func resetFixtures() {
        do {
            if FileManager.default.fileExists(atPath: Self.marksFile.path) { try FileManager.default.removeItem(at: Self.marksFile) }
            if FileManager.default.fileExists(atPath: Self.threadsFile.path) { try FileManager.default.removeItem(at: Self.threadsFile) }
            confirmedMarks = [:]
        } catch {
            notice = "Could not reset the saved journal art."
            return
        }
        threads = Self.fixtures()
        for user in Self.users { activityReads.removeValue(forKey: user.id) }
        persistJournalActivityReads()
        path.removeAll()
        discoverFilter = .random
        mineFilter = .all
        notice = "Round-one sample data restored."
    }

    private static func fixtures() -> [CurioThread] {
        let prompts = [
            "Find something yellow.", "What’s blooming on your block?", "Show me a rainy-day color.",
            "Where did the sunlight land?", "What’s in your fruit bowl?", "A window worth stopping for?",
            "Match my morning sky.", "Find a tiny pattern.", "What made you look twice?",
            "Show me something soft.", "A color from your commute.", "What feels like spring?",
            "Find an accidental still life.", "What’s on your desk today?", "Show me a quiet corner.",
            "A shape hiding in plain sight.", "Find this shade of green.", "What are you carrying?",
            "Show me a favorite shadow.", "What’s moving around you?", "Find something handmade.",
            "A detail from dinner.", "What caught the evening light?", "Show me today’s texture.",
            "Where did you pause?"
        ]
        let symbols = ["bicycle", "camera.macro", "umbrella.fill", "sunflower.fill", "carrot.fill", "window.vertical.open", "cloud.sun.fill", "circle.hexagongrid.fill", "eye.fill"]
        let colors = ["rose", "gold", "blue", "ochre", "green", "plum", "mint", "orange", "pink"]
        let base = Date().addingTimeInterval(-120)
        let creatorIDs = [
            "A", "I", "E", "D", "A", "H", "I", "D", "A", "E",
            "F", "H", "I", "D", "A", "E", "F", "H", "I", "D",
            "A", "E", "F", "H", "I"
        ]
        let joinTestIndexes: Set<Int> = [1, 2, 3, 6, 10, 14, 18, 22]
        let regularContributorPool = ["D", "E", "F", "H", "I", "C", "J", "G"]
        var result = prompts.enumerated().map { index, prompt in
            let creatorID = creatorIDs[index]
            let count = index == 4 ? 9 : [1, 1, 3, 5, 4, 5, 2, 7, 1][index % 9]
            var contributorIDs = [creatorID]
            if joinTestIndexes.contains(index), count > 1, creatorID != "C" {
                contributorIDs.append("C")
            }
            for candidate in regularContributorPool where contributorIDs.count < count {
                if !contributorIDs.contains(candidate) {
                    contributorIDs.append(candidate)
                }
            }
            let photos = contributorIDs.enumerated().map { offset, userID in
                CurioPhoto(
                    id: UUID(),
                    userID: userID,
                    symbol: symbols[(index + offset) % symbols.count],
                    colorName: colors[(index + offset) % colors.count],
                    acceptedAt: base.addingTimeInterval(Double(index * 4 + offset))
                )
            }
            let messages: [CurioMessage]
            if index == 2 {
                messages = [
                    CurioMessage(
                        id: UUID(),
                        userID: creatorID,
                        body: "I noticed the color before the rain started.",
                        sentAt: base.addingTimeInterval(Double(index * 4) + 0.5)
                    )
                ]
            } else if index == 1 {
                messages = [
                    CurioMessage(
                        id: UUID(),
                        userID: creatorID,
                        body: "I found this on my walk.",
                        sentAt: base.addingTimeInterval(200)
                    )
                ]
            } else {
                messages = []
            }
            return CurioThread(
                id: index == 0 ? "YELLOW" : "DISCOVER-\(index + 1)",
                creatorID: creatorID,
                prompt: prompt,
                isPrivate: creatorID == "H" && index % 2 == 1,
                expiresAt: Date().addingTimeInterval(index == 9 ? 45 : CurioThread.roundDuration - Double(index * 8)),
                photos: photos,
                messages: messages,
                deliveredTo: Set(users.map(\.id).filter { $0 != creatorID })
            )
        }

        let archivedUsers = users.filter { $0.id != "G" }
        let archivedPhotos = archivedUsers.prefix(9).enumerated().map { offset, user in
            CurioPhoto(
                id: UUID(), userID: user.id,
                symbol: symbols[offset % symbols.count], colorName: colors[offset % colors.count],
                acceptedAt: base.addingTimeInterval(Double(offset * 20))
            )
        }
        result.append(
            CurioThread(
                id: "SUNLIGHT", creatorID: "A", prompt: "What caught the sunlight?", isPrivate: false,
                expiresAt: Date().addingTimeInterval(-3600), photos: archivedPhotos,
                messages: [
                    CurioMessage(id: UUID(), userID: "B", body: "I found mine on the walk home.", sentAt: base.addingTimeInterval(220)),
                    CurioMessage(id: UUID(), userID: "A", body: "The colors look so good together.", sentAt: base.addingTimeInterval(240))
                ],
                deliveredTo: Set(users.dropFirst().map(\.id))
            )
        )
        return result
    }
}

extension Color {
    static let curioCanvas = Color(hex: 0xFEF8EC)
    static let curioPaper = Color(hex: curioPaperHex)
    static let curioPencilBrown = Color(hex: curioPencilBrownHex)
    private static let curioPaperHex: UInt = 0xFFFCF5
    private static let curioPencilBrownHex: UInt = 0x79593D
    static let curioInk = Color(hex: 0x49392F)
    static let curioPlum = Color(hex: 0x59434D)
    static let curioAction = Color(hex: 0x502653)
    static let curioSelected = Color(hex: 0x982E50)
    static let curioSecondary = Color(hex: 0x635866)
    static let curioEdge = Color(hex: 0xDFD9CE)
    static let curioReceived = Color(hex: 0xEDE7E0)
    static let curioSent = Color(hex: 0xEADCE4)
    static let curioEmpty = Color(hex: 0xE9E4DC)
    static let curioAvatar = Color(hex: 0xE3D3CB)

    static func deadlinePaper(progress: Double) -> Color {
        return Color(
            .sRGB,
            red: interpolateChannel(shift: 16, progress: progress),
            green: interpolateChannel(shift: 8, progress: progress),
            blue: interpolateChannel(shift: 0, progress: progress),
            opacity: 1
        )
    }

    private static func interpolateChannel(shift: Int, progress: Double) -> Double {
        let start = Double((curioPaperHex >> shift) & 0xff) / 255
        let end = Double((curioPencilBrownHex >> shift) & 0xff) / 255
        return start + (end - start) * progress
    }

    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 8) & 0xff) / 255,
            blue: Double(hex & 0xff) / 255,
            opacity: alpha
        )
    }

    static func curio(_ name: String) -> Color {
        switch name {
        case "yellow": Color(hex: 0xE7C34F)
        case "gold": Color(hex: 0xC7A34E)
        case "orange": Color(hex: 0xD58A4B)
        case "blue": Color(hex: 0x6F91A7)
        case "green": Color(hex: 0x718C69)
        case "purple", "plum": .curioPlum
        case "pink", "rose": Color(hex: 0xC97C87)
        case "mint": Color(hex: 0x8AA99A)
        case "indigo": Color(hex: 0x6E668D)
        case "red": Color(hex: 0xA84F4F)
        case "ochre": Color(hex: 0xAA814F)
        default: Color(hex: 0xA68B6A)
        }
    }
}
