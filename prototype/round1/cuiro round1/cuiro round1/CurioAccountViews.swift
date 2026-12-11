import ImageIO
import PhotosUI
import SwiftUI

struct CurioEmailLogin: View {
    let store: CurioStore
    @State private var email = ""
    @State private var password = ""
    @State private var creating = false
    @State private var working = false
    @State private var message: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(creating ? "Create your Curio account" : "Sign in to Curio")
                    .font(.curio(.largeTitle))
                    .accessibilityAddTraits(.isHeader)
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                SecureField("Password", text: $password)
                    .textContentType(creating ? .newPassword : .password)
                if let message { Text(message).accessibilityAddTraits(.updatesFrequently) }
                Button(creating ? "Create account" : "Sign in", action: submit)
                    .buttonStyle(.borderedProminent)
                    .disabled(working || !email.contains("@") || password.isEmpty)
                Button(creating ? "Already have an account? Sign in" : "Create an account") {
                    creating.toggle()
                    message = nil
                }
                .disabled(working)
                if working { ProgressView() }
            }
            .textFieldStyle(.roundedBorder)
            .padding(24)
            .frame(maxWidth: 480)
            .frame(maxWidth: .infinity)
        }
        .background(Color.curioCanvas.ignoresSafeArea())
    }

    private func submit() {
        working = true
        message = nil
        Task {
            defer { working = false }
            do {
                let complete = try await store.authenticate(
                    email: email.trimmingCharacters(in: .whitespacesAndNewlines), password: password, create: creating
                )
                if !complete {
                    creating = false
                    password = ""
                    message = "Check your email for a confirmation link, then return here to sign in."
                }
            } catch {
                message = error.localizedDescription
            }
        }
    }
}

struct CurioProfileAvatar: View {
    let data: Data?
    let name: String
    let size: CGFloat

    var body: some View {
        Group {
            if let data, let image = UIImage(data: data) {
                Image(uiImage: image).resizable().scaledToFill()
            } else {
                Text(String(name.prefix(1)))
                    .font(.curio(.title2).bold())
                    .foregroundStyle(Color.curioAction)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.curioAvatar)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }
}

struct CurioProfileEditor: View {
    let store: CurioStore
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var avatar: Data?
    @State private var replaceAvatar = false
    @State private var photo: PhotosPickerItem?
    @State private var loading = true
    @State private var saving = false
    @State private var message: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    CurioProfileAvatar(data: avatar, name: name, size: 86)
                    PhotosPicker("Choose avatar", selection: $photo, matching: .images)
                    if avatar != nil {
                        Button("Remove avatar") {
                            photo = nil
                            avatar = nil
                            replaceAvatar = true
                        }
                    }
                    TextField("Username", text: $name)
                        .textContentType(.nickname)
                        .textFieldStyle(.roundedBorder)
                    if let message { Text(message) }
                    if loading || saving { ProgressView() }
                }
                .disabled(loading || saving)
                .padding(24)
            }
            .background(Color.curioCanvas.ignoresSafeArea())
            .curioNavigationTitle("Edit profile")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(loading || saving || photo != nil || !(1...40).contains(cleanName.count))
                }
            }
        }
        .task {
            defer { loading = false }
            do { try await store.loadAccountProfile() }
            catch { message = error.localizedDescription }
            name = store.accountProfile?.name ?? store.selectedUser.name
            avatar = store.accountProfile?.avatar.flatMap { Data(base64Encoded: $0) }
        }
        .task(id: photo) {
            guard let photo else { return }
            do {
                guard let data = try await photo.loadTransferable(type: Data.self),
                      let source = CGImageSourceCreateWithData(data as CFData, nil),
                      let thumbnail = CGImageSourceCreateThumbnailAtIndex(source, 0, [
                        kCGImageSourceCreateThumbnailFromImageAlways: true,
                        kCGImageSourceCreateThumbnailWithTransform: true,
                        kCGImageSourceThumbnailMaxPixelSize: 192
                      ] as CFDictionary),
                      let jpeg = UIImage(cgImage: thumbnail).jpegData(compressionQuality: 0.72),
                      jpeg.count <= 49_152 else { throw URLError(.cannotDecodeContentData) }
                guard !Task.isCancelled, self.photo == photo else { return }
                avatar = jpeg
                replaceAvatar = true
                message = nil
                self.photo = nil
            } catch {
                guard !Task.isCancelled, self.photo == photo else { return }
                message = "Couldn’t read that photo. Choose another image."
                self.photo = nil
            }
        }
    }

    private var cleanName: String { name.trimmingCharacters(in: .whitespacesAndNewlines) }

    private func save() {
        saving = true
        message = nil
        Task {
            defer { saving = false }
            do {
                try await store.saveAccountProfile(name: cleanName, avatar: avatar, replaceAvatar: replaceAvatar)
                dismiss()
            } catch {
                message = error.localizedDescription
            }
        }
    }
}
