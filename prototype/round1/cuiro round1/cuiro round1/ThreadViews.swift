import SwiftUI
import PhotosUI
import UIKit

enum PhotoFormMode: Hashable {
    case create
    case join(String)
}

private struct CropSession: Identifiable {
    let id = UUID()
    let image: UIImage
}

struct PhotoFormView: View {
    let store: CurioStore
    let mode: PhotoFormMode
    @State private var prompt = ""
    @State private var draftPhotoID = UUID()
    @State private var audience = JournalAudience.everyone
    @State private var selectedSymbol = "camera.macro"
    @State private var selectedColor = "orange"
    @State private var imageData: Data?
    @State private var cropSession: CropSession?
    @State private var pendingCameraData: Data?
    @State private var photoItem: PhotosPickerItem?
    @State private var isLoadingPhoto = false
    @State private var photoError: String?
    @State private var showsCamera = false
    @State private var isConfirmed = false
    @State private var showsAppearance = false
    @State private var submitIsArmed = false
    @State private var appearance = JournalAppearanceSnapshot.recommended(for: .dailyNotebook)

    private let choices = [
        ("bicycle", "yellow"), ("camera.macro", "orange"),
        ("leaf.fill", "green"), ("moon.stars.fill", "indigo")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                if isConfirmed && mode == .create {
                    Text(showsAppearance ? "Style your journal" : "Write your question")
                        .font(.curio(.title).bold())
                        .accessibilityAddTraits(.isHeader)
                } else {
                    if !isConfirmed {
                        Text("Choose your photo").font(.curio(.title).bold())
                    }
                    PhotoTile(
                        photo: CurioPhoto(
                            id: draftPhotoID,
                            userID: store.selectedUserID,
                            symbol: selectedSymbol,
                            colorName: selectedColor,
                            imageData: imageData
                        ),
                        name: store.selectedUser.name
                    )
                    .aspectRatio(1, contentMode: .fit)
                    .frame(maxWidth: 420)
                    .frame(maxWidth: .infinity)
                }
                if let photoError {
                    Label(photoError, systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.red)
                }
                if isConfirmed {
                    ConfirmedPhotoForm(
                        store: store,
                        mode: mode,
                        prompt: $prompt,
                        audience: $audience,
                        appearance: $appearance,
                        showsAppearance: $showsAppearance,
                        canSubmit: submitIsArmed,
                        onRetake: {
                            submitIsArmed = false
                            isConfirmed = false
                            showsAppearance = false
                        },
                        onSubmit: submit
                    )
                } else {
                    PhotoSourceButtons(
                        photoItem: $photoItem,
                        showsCamera: $showsCamera,
                        isLoading: isLoadingPhoto
                    )
                    Text("Or choose a simulator sample")
                        .font(.curio(.headline))
                    HStack {
                        ForEach(choices, id: \.0) { symbol, color in
                            Button {
                                imageData = nil
                                selectedSymbol = symbol
                                selectedColor = color
                                photoError = nil
                            } label: {
                                Image(systemName: symbol)
                                    .font(.curio(.title2))
                                    .frame(maxWidth: .infinity, minHeight: 64)
                                    .background(Color.curio(color).opacity(selectedSymbol == symbol && imageData == nil ? 0.8 : 0.18), in: RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Choose \(color) sample")
                        }
                    }
                    Button {
                        isConfirmed = true
                        submitIsArmed = false
                        Task {
                            try? await Task.sleep(for: .milliseconds(400))
                            submitIsArmed = true
                        }
                    } label: {
                        Text("Use this photo")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .disabled(isLoadingPhoto)
                }
            }
            .padding()
        }
        .safeAreaInset(edge: .top, spacing: 0) {
            if mode == .create {
                JournalCreationProgress(current: !isConfirmed ? 1 : (showsAppearance ? 3 : 2))
            }
        }
        .disabled(store.submitting)
        .curioNavigationTitle(LocalizedStringKey(modeTitle))
        .sheet(isPresented: $showsCamera, onDismiss: finishCameraCapture) {
            CameraPicker { data in
                pendingCameraData = data
            }
        }
        .fullScreenCover(item: $cropSession) { session in
            SquareCropView(
                image: session.image,
                onCancel: {
                    cropSession = nil
                },
                onUse: { croppedData in
                    imageData = croppedData
                    selectedColor = "gray"
                    photoError = nil
                    cropSession = nil
                }
            )
        }
        .onChange(of: photoItem) {
            loadSelectedPhoto()
        }
    }

    private var modeTitle: String {
        switch mode {
        case .create: "New invitation"
        case .join: "Add a photo"
        }
    }

    private func loadSelectedPhoto() {
        guard let photoItem else { return }
        isLoadingPhoto = true
        photoError = nil
        Task {
            do {
                guard let loadedData = try await photoItem.loadTransferable(type: Data.self),
                      UIImage(data: loadedData) != nil else {
                    throw PhotoSelectionError.invalidImage
                }
                beginCropping(loadedData)
            } catch {
                photoError = "The photo could not be loaded. Try another image."
            }
            isLoadingPhoto = false
        }
    }

    private func beginCropping(_ data: Data) {
        guard let image = UIImage(data: data) else {
            photoError = "The selected file is not a supported image."
            return
        }
        cropSession = CropSession(image: image)
    }

    private func finishCameraCapture() {
        guard let pendingCameraData else { return }
        self.pendingCameraData = nil
        beginCropping(pendingCameraData)
    }

    private func submit() {
        switch mode {
        case .create:
            store.publish(
                prompt: prompt,
                audience: audience,
                symbol: selectedSymbol,
                colorName: selectedColor,
                imageData: imageData
                , appearance: appearance
            )
        case .join(let threadID):
            store.join(
                threadID: threadID,
                symbol: selectedSymbol,
                colorName: selectedColor,
                imageData: imageData
            )
        }
    }
}

private struct JournalCreationProgress: View {
    let current: Int
    private let steps: [LocalizedStringKey] = ["Photo", "Question", "Style"]

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            ForEach(steps.indices, id: \.self) { index in
                let number = index + 1
                VStack(alignment: .leading, spacing: 5) {
                    Capsule()
                        .fill(number == current ? Color(hex: 0xDFB150)
                            : number < current ? Color.curioPencilBrown : Color.curioEdge)
                        .frame(height: 5)
                    Text("\(number). \(Text(steps[index]))")
                        .font(.curio(.caption).weight(number == current ? .bold : .regular))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .foregroundStyle(Color.curioInk)
        .background(Color.curioCanvas)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Step \(current) of 3, \(Text(steps[current - 1]))")
    }
}

struct PromptSuggestionButtons: View {
    @Binding var prompt: String

    private let suggestions = [
        "Match my photo!",
        "Find this color!",
        "I want to see…"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Try a prompt")
                .font(.curio(.caption).weight(.semibold))
                .foregroundStyle(.secondary)
            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(suggestions, id: \.self) { suggestion in
                        Button(suggestion) {
                            prompt = suggestion
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.small)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }
}

struct ConfirmedPhotoForm: View {
    let store: CurioStore
    let mode: PhotoFormMode
    @Binding var prompt: String
    @Binding var audience: JournalAudience
    @Binding var appearance: JournalAppearanceSnapshot
    @Binding var showsAppearance: Bool
    let canSubmit: Bool
    let onRetake: () -> Void
    let onSubmit: () -> Void
    @FocusState private var promptIsFocused: Bool

    var body: some View {
        if mode == .create {
            Button(showsAppearance ? "Back to question" : "Choose another photo") {
                if showsAppearance { showsAppearance = false } else { onRetake() }
            }
            .buttonStyle(.plain)
            .underline()
        }
        switch mode {
        case .create:
            if !showsAppearance {
                VStack(alignment: .leading, spacing: 12) {
                    TextField("Find something yellow.", text: $prompt, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .focused($promptIsFocused)
                        .onAppear { promptIsFocused = true }
                        .onChange(of: prompt) {
                            if prompt.count > 140 {
                                prompt = String(prompt.prefix(140))
                            }
                        }
                    Text("\(prompt.count)/140")
                        .font(.curio(.caption).monospacedDigit())
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                    PromptSuggestionButtons(prompt: $prompt)
                    Button("Continue to style") { showsAppearance = true }
                        .buttonStyle(.borderedProminent)
                        .disabled(prompt.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            } else {
                JournalAppearanceEditor(appearance: $appearance)
                Picker("Who can join?", selection: $audience) {
                    ForEach(JournalAudience.allCases, id: \.self) { option in
                        Text(option.title).tag(option)
                    }
                }
                .pickerStyle(.menu)
                .disabled(!store.supportsConnections)
                Text(audience == .everyone ? "Anyone signed in can see and join this invitation." :
                     audience == .followers ? "Only people following you can see and join." :
                     "Only people you follow who also follow you can see and join.")
                    .font(.curio(.caption))
                    .foregroundStyle(Color.curioSecondary)
            }
        case .join(let threadID):
            if let thread = store.thread(id: threadID) {
                Text(thread.prompt)
                    .font(.curio(.title2).bold())
            }
        }
        if mode != .create || showsAppearance {
            Label("After you add it, your photo stays in the journal.", systemImage: "lock.fill")
                .font(.curio(.footnote))
                .foregroundStyle(.secondary)
            Button(action: onSubmit) {
                HStack {
                    if store.submitting { ProgressView() }
                    Text(submitTitle)
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(hex: 0xDFB150))
            .foregroundStyle(Color.curioInk)
            .controlSize(.large)
            .disabled(store.submitting || (store.usesCloud && !store.cloudOnline) || !canSubmit)
            if mode != .create {
                Button("Choose another photo", action: onRetake)
                    .buttonStyle(.plain)
                    .underline()
            }
        }
    }

    private var submitTitle: String {
        if store.submitting { return mode == .create ? "Publishing…" : "Joining…" }
        return switch mode {
        case .create: "Publish invitation"
        case .join: "Add my photo"
        }
    }
}

struct OpeningJournalView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var takingLonger = false

    var body: some View {
        VStack(spacing: 16) {
            ProgressView("Opening your journal…")
            if takingLonger {
                Text("Your photo was submitted. We’re still loading the journal.")
                    .multilineTextAlignment(.center)
                Button("Back to home") { dismiss() }
                    .buttonStyle(.bordered)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .curioNavigationTitle("Journal")
        .task {
            try? await Task.sleep(for: .seconds(12))
            if !Task.isCancelled { takingLonger = true }
        }
    }
}

struct ThreadView: View {
    let store: CurioStore
    let threadID: String

    var body: some View {
        if let thread = store.thread(id: threadID) {
            if store.isMember(of: thread) {
                JournalArtView(store: store, threadID: thread.id)
            } else {
                JournalInvitationCover(store: store, thread: thread)

            }
        } else {
            ContentUnavailableView("Thread unavailable", systemImage: "exclamationmark.triangle")
        }
    }
}

struct ThreadSummary: View {
    let store: CurioStore
    let thread: CurioThread

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(store.name(for: thread.creatorID)) · \(thread.audience.title)")
                .font(.curio(.caption))
                .foregroundStyle(.secondary)
            Text(thread.prompt)
                .font(.curio(.largeTitle).bold())
            HStack {
                Label("\(thread.participantCount)/9 people", systemImage: "person.2.fill")
                Spacer()
                if thread.isExpired {
                    Label("Saved", systemImage: "clock.fill")
                } else {
                    Label("1 hour round", systemImage: "clock.fill")
                }
            }
            .font(.curio(.subheadline).weight(.semibold))
        }
    }
}

struct PhotoStrip: View {
    let store: CurioStore
    let photos: [CurioPhoto]

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 10) {
                ForEach(photos) { photo in
                    PhotoTile(photo: photo, name: store.name(for: photo.userID))
                        .frame(width: 150, height: 180)
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

struct ConversationView: View {
    let store: CurioStore
    let messages: [CurioMessage]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Conversation")
                .font(.curio(.title2).bold())
            if messages.isEmpty {
                Text("No messages yet. Say what you noticed.")
                    .foregroundStyle(.secondary)
            }
            ForEach(messages) { message in
                ConversationMessageBubble(
                    authorName: store.name(for: message.userID),
                    messageText: message.body,
                    sentAt: message.sentAt,
                    isCurrentUser: message.userID == store.selectedUserID
                )
            }
        }
    }
}

struct ConversationMessageBubble: View {
    let authorName: String
    let messageText: String
    let sentAt: Date
    let isCurrentUser: Bool

    var body: some View {
        HStack {
            if isCurrentUser {
                Spacer(minLength: 44)
            }

            VStack(alignment: isCurrentUser ? .trailing : .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(isCurrentUser ? "You" : authorName)
                        .font(.curio(.caption).bold())
                    Text(sentAt, style: .time)
                        .font(.curio(.caption2))
                        .foregroundStyle(Color.curioSecondary)
                }
                Text(messageText)
                    .multilineTextAlignment(isCurrentUser ? .trailing : .leading)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .foregroundStyle(Color.curioInk)
            .background(
                isCurrentUser ? Color.curioSent : Color.curioReceived,
                in: RoundedRectangle(cornerRadius: 14)
            )

            if !isCurrentUser {
                Spacer(minLength: 44)
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(
            isCurrentUser
                ? "You said: \(messageText)"
                : "\(authorName) said: \(messageText)"
        )
    }
}

struct MessageComposer: View {
    @Binding var message: String
    let onSend: () -> Void

    var body: some View {
        HStack {
            TextField("Write a message", text: $message)
                .textFieldStyle(.roundedBorder)
            Button("Send", action: onSend)
                .disabled(message.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
    }
}
