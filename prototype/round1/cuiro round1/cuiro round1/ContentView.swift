import SwiftUI

struct ContentView: View {
    @State private var store = CurioStore()

    var body: some View {
        Group {
            if store.accountChanging {
                ProgressView("Signing out…")
            } else if store.usesCloud && !store.emailSignedIn {
                CurioEmailLogin(store: store)
            } else {
                journalNavigation
            }
        }
        .task(id: store.emailSignedIn && !store.accountChanging) { await store.pollCloud() }
        .alert("Curio", isPresented: Binding(
            get: { store.notice != nil },
            set: { if !$0 { store.notice = nil } }
        )) {
            Button("OK") { store.notice = nil }
        } message: {
            Text(store.notice ?? "")
        }
        .font(.curio(.body))
        .tint(Color.curioAction)
    }

    private var journalNavigation: some View {
        NavigationStack(path: $store.path) {
            HomeView(store: store)
                .navigationDestination(for: CurioRoute.self) { route in
                    Group {
                        switch route {
                        case .create: PhotoFormView(store: store, mode: .create)
                        case .join(let threadID): PhotoFormView(store: store, mode: .join(threadID))
                        case .thread(let threadID): ThreadView(store: store, threadID: threadID)
                        case .journal(let threadID): JournalView(store: store, threadID: threadID)
                        }
                    }
                    .background(Color.curioCanvas.ignoresSafeArea())
                }
        }

    }
}

struct HomeView: View {
    let store: CurioStore

    var body: some View {
        VStack(spacing: 8) {
            HStack(alignment: .top, spacing: 8) {
                CurioPageHeading(page: pageHeading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                SettingsAccountMenu(store: store)
            }
            .padding(.horizontal, 22)
            .padding(.top, 8)

            Group {
                switch store.selectedSection {
                case .discover: DiscoverView(store: store)
                case .inbox: InboxView(store: store)
                case .mine: MineView(store: store)
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .background(Color.curioCanvas.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            CurioBottomNavigation(store: store)
        }
    }

    private var pageHeading: CurioPageHeading.Page {
        switch store.selectedSection {
        case .discover: store.discoverFilter == .following ? .home : .discover
        case .inbox: .inbox
        case .mine: .mine
        }
    }
}

struct DiscoverView: View {
    let store: CurioStore
    private let columns = [
        GridItem(.flexible(), spacing: 14, alignment: .top),
        GridItem(.flexible(), spacing: 14, alignment: .top)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                CurioSegments(choices: DiscoverFilter.allCases, selection: Bindable(store).discoverFilter,
                              label: "Discover source", title: \.localizedTitle)

                let threads = store.discoverThreads()
                LazyVGrid(columns: columns, alignment: .leading, spacing: 18) {
                    ForEach(threads) { thread in
                        Button { store.open(thread) } label: {
                            ThreadPolaroid(store: store, thread: thread)
                        }
                        .buttonStyle(.plain)
                    }
                }

                if threads.isEmpty {
                    ContentUnavailableView {
                        Label("No open invitations", systemImage: "person.2.slash")
                            .font(.curio(.title2))
                    } description: {
                        Text("People you follow have no open threads right now.")
                            .font(.curio(.body))
                    }
                    .padding(.vertical, 50)
                }
            }
            .padding(.horizontal, 22)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .overlay(alignment: .bottomTrailing) {
            Button { store.path.append(.create) } label: {
                CurioPencilIcon.createNew.image(size: 34)
                    .frame(width: 52, height: 52)
                    .background(Color.curioPaper, in: Circle())
                    .overlay { Circle().strokeBorder(Color.curioEdge) }
                    .shadow(color: .black.opacity(0.13), radius: 4, y: 2)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("New invitation")
            .padding(.trailing, 22)
            .padding(.bottom, 18)
        }
    }
}

struct InboxView: View {
    let store: CurioStore

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                let threads = store.inboxThreads()
                ForEach(threads) { thread in
                    InboxThreadRow(store: store, thread: thread)
                }
                if threads.isEmpty {
                    ContentUnavailableView {
                        Label("No activity yet", systemImage: "tray")
                            .font(.curio(.title2))
                    } description: {
                        Text("Threads appear here after you contribute and someone adds a photo or message.")
                            .font(.curio(.body))
                    }
                    .padding(.top, 80)
                }
            }
            .padding(.horizontal, 22)
        }
    }
}

struct InboxThreadRow: View {
    let store: CurioStore
    let thread: CurioThread
    @Environment(\.dynamicTypeSize) private var dynamicType

    var body: some View {
        Button { store.open(thread) } label: {
            let metadataLayout = dynamicType.isAccessibilitySize
                ? AnyLayout(VStackLayout(alignment: .leading, spacing: 5))
                : AnyLayout(HStackLayout(spacing: 12))
            HStack(alignment: dynamicType.isAccessibilitySize ? .top : .center, spacing: 12) {
                CompactThreadThumbnail(thread: thread)
                metadataLayout {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(thread.prompt)
                            .font(.curio(.subheadline).weight(.semibold))
                            .foregroundStyle(Color.curioInk)
                            .lineLimit(dynamicType.isAccessibilitySize ? nil : 1)
                        Text(store.latestActivityText(for: thread))
                            .font(.curio(.caption))
                            .foregroundStyle(Color.curioSecondary)
                            .lineLimit(dynamicType.isAccessibilitySize ? nil : 2)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    Text(thread.latestActivityAt, style: .relative)
                        .font(.curio(.caption2))
                        .foregroundStyle(Color.curioSecondary)
                        .fixedSize(horizontal: !dynamicType.isAccessibilitySize, vertical: true)
                }
            }
            .padding(.vertical, 14)
            .overlay(alignment: .bottom) { Divider().foregroundStyle(Color.curioEdge) }
        }
        .buttonStyle(.plain)
    }
}

struct MineView: View {
    let store: CurioStore
    @State private var showsFollowing = false
    private let columns = [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                MineProfileHeader(store: store)
                Button {
                    showsFollowing = true
                } label: {
                    HStack {
                        Label("Following", systemImage: "person.2")
                        Spacer()
                        Text("\(store.followingUserIDs.count)")
                        Image(systemName: "chevron.right")
                    }
                    .font(.curio(.subheadline).weight(.semibold))
                    .foregroundStyle(Color.curioInk)
                    .padding(14)
                    .background(Color.curioPaper, in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
                CurioSegments(choices: MineFilter.allCases, selection: Bindable(store).mineFilter,
                              label: "Thread role", title: { LocalizedStringKey($0.rawValue) })
                MineSection(title: "Active", threads: store.mineThreads(saved: false), store: store, archived: false, columns: columns)
                MineSection(title: "Saved journals", threads: store.mineThreads(saved: true), store: store, archived: true, columns: columns)
                if !store.usesCloud { DemoControls(store: store) }
            }
            .padding(.horizontal, 22)
            .padding(.bottom, 24)
        }
        .sheet(isPresented: $showsFollowing) {
            FollowingListView(store: store)
        }
    }
}

struct FollowingListView: View {
    let store: CurioStore
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var people: [CurioDirectoryEntry] = []
    @State private var loading = true
    @State private var saving = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            VStack {
                if let errorMessage {
                    Text(errorMessage).font(.curio(.caption)).padding(.horizontal)
                }
                List {
                    if loading {
                        ProgressView()
                    } else if people.isEmpty && errorMessage == nil {
                        Text(query.isEmpty ? "No people followed yet" : "No matching people")
                    }
                    ForEach(people) { person in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(person.name).font(.curio(.headline))
                                Text(person.id).font(.curio(.caption)).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button(person.following ? "Unfollow" : "Follow") {
                                saving = true
                                Task {
                                    defer { saving = false }
                                    do {
                                        try await store.setFollowing(person.id, enabled: !person.following)
                                        await load(query)
                                    } catch {
                                        errorMessage = error.localizedDescription
                                    }
                                }
                            }
                            .buttonStyle(.bordered)
                            .disabled(saving)
                        }
                    }
                }
                .searchable(text: $query, prompt: "Name or user ID")
            }
            .curioNavigationTitle("Following")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .task(id: query) {
            let currentQuery = query
            do {
                if !currentQuery.isEmpty { try await Task.sleep(for: .milliseconds(250)) }
                await load(currentQuery)
            } catch {}
        }
        .presentationDetents([.medium, .large])
    }

    private func load(_ currentQuery: String) async {
        loading = true
        errorMessage = nil
        do {
            let results = try await store.followingDirectory(query: currentQuery)
            guard !Task.isCancelled, query == currentQuery else { return }
            people = results
        } catch {
            guard !Task.isCancelled, query == currentQuery else { return }
            people = []
            errorMessage = error.localizedDescription
        }
        loading = false
    }
}

struct MineProfileHeader: View {
    let store: CurioStore
    @State private var editsProfile = false

    var body: some View {
        HStack(spacing: 14) {
            CurioProfileAvatar(data: store.accountProfile?.avatar.flatMap { Data(base64Encoded: $0) },
                               name: store.selectedUser.name, size: 52)
            VStack(alignment: .leading, spacing: 3) {
                Text(store.selectedUser.name).font(.curio(.title2).bold())
                Text("\(store.selectedUser.id) · Test \(store.selectedUser.testRole.lowercased())")
                    .font(.curio(.caption))
                    .foregroundStyle(.white.opacity(0.8))
            }
            .foregroundStyle(.white)
            Spacer()
            if store.usesCloud {
                Button("Edit profile", systemImage: "pencil") { editsProfile = true }
                    .labelStyle(.iconOnly)
                    .foregroundStyle(.white)
                    .frame(minWidth: 44, minHeight: 44)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
        .background(Color.curioPlum, in: RoundedRectangle(cornerRadius: 16))
        .sheet(isPresented: $editsProfile) { CurioProfileEditor(store: store) }
    }
}

struct MineSection: View {
    let title: String
    let threads: [CurioThread]
    let store: CurioStore
    let archived: Bool
    let columns: [GridItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.curio(.title2).bold()).foregroundStyle(Color.curioInk)
            if threads.isEmpty {
                Text("Nothing here yet.").font(.curio(.subheadline)).foregroundStyle(Color.curioSecondary)
            } else {
                LazyVGrid(columns: columns, spacing: 18) {
                    ForEach(threads) { thread in
                        Button { store.open(thread) } label: {
                            ThreadPolaroid(store: store, thread: thread, archived: archived)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

struct SettingsAccountMenu: View {
    let store: CurioStore

    var body: some View {
        Menu {
            Section("Signed in as \(store.selectedUser.name)") {
                if store.usesCloud {
                    Text(store.cloudOnline ? "Connected to Curio Test" : "Connecting to Curio Test")
                    Button("Sign out", role: .destructive) { Task { await store.signOut() } }
                }
                ForEach(store.usesCloud ? [] : CurioStore.users) { user in
                    Button {
                        store.switchAccount(to: user.id)
                    } label: {
                        if user.id == store.selectedUserID {
                            Label("\(user.id) · \(user.name) — \(user.testRole)", systemImage: "checkmark")
                                .font(.curio(.body))
                        } else {
                            Text("\(user.id) · \(user.name) — \(user.testRole)")
                                .font(.curio(.body))
                        }
                    }
                }
            }
        } label: {
            CurioPencilIcon.settings.image(size: 32)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Settings and account")
    }
}

struct CurioBottomNavigation: View {
    let store: CurioStore

    var body: some View {
        HStack {
            ForEach(HomeSection.allCases) { section in
                let active = store.selectedSection == section
                Button {
                    store.selectedSection = section
                    store.path.removeAll()
                } label: {
                    VStack(spacing: 3) {
                        section.pencilIcon.image(size: 32)
                        Text(section.rawValue).font(.curio(.footnote).weight(active ? .semibold : .medium))
                        CurioPencilUnderline(active: active)
                    }
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .foregroundStyle(active ? Color.curioInk : Color.curioSecondary)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(active ? .isSelected : [])
            }
        }
        .padding(.horizontal, 8)
        .padding(.top, 6)
        .background(Color.curioPaper.shadow(.drop(color: .black.opacity(0.08), radius: 2, y: -1)))
    }
}

enum CurioPencilIcon: String {
    case home = "Home"
    case inbox = "Inbox"
    case mine = "Mine"
    case settings = "Settings"
    case createNew = "CreateNew"
    case select = "Select"
    case insert = "Insert"
    case draw = "Draw"

    func image(size: CGFloat) -> some View {
        Image("CurioPencil" + rawValue)
            .renderingMode(.original)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .accessibilityHidden(true)
    }
}

struct CurioPencilUnderline: View {
    let active: Bool

    var body: some View {
        Path { path in
            path.move(to: CGPoint(x: 1, y: 2.6))
            path.addQuadCurve(to: CGPoint(x: 14, y: 1.1), control: CGPoint(x: 7, y: 0.9))
            path.addQuadCurve(to: CGPoint(x: 31, y: 2), control: CGPoint(x: 24, y: 0.3))
        }
        .stroke(Color.curioPencilBrown, style: StrokeStyle(lineWidth: 1.7, lineCap: .round))
        .frame(width: 32, height: 4)
        .opacity(active ? 1 : 0)
        .accessibilityHidden(true)
    }
}

struct DemoControls: View {
    let store: CurioStore

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Round-one test controls").font(.curio(.headline))
            HStack {
                Button("Expire active journals") { store.advanceDemoClock() }
                Button("Reset samples") { store.resetFixtures() }
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .background(Color.curioPaper, in: RoundedRectangle(cornerRadius: 14))
    }
}

#Preview { ContentView() }
