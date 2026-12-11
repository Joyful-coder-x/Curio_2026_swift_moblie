import SwiftUI

struct ContentView: View {
    @State private var store = CurioStore()
    @State private var weather = WeatherPreference()
    @Environment(\.scenePhase) private var scenePhase

    private var weatherViewer: String {
        store.usesCloud && !store.cloudOnline ? "" : store.selectedUserID
    }

    var body: some View {
        Group {
            if store.accountChanging {
                ProgressView("Signing out…")
            } else if store.usesCloud && !store.emailSignedIn {
                CurioEmailLogin(store: store)
            } else if store.usesCloud && !store.cloudOnline {
                VStack(spacing: 14) {
                    ProgressView()
                    Text(store.syncFailed ? "Couldn’t load your journals. Retrying…" : "Loading your journals…")
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.curioCanvas.ignoresSafeArea())
            } else {
                journalNavigation
            }
        }
        .environment(weather)
        .task(id: weatherViewer + (scenePhase == .active ? ".active" : ".paused")) {
            let active = scenePhase == .active
            weather.update(viewer: weatherViewer, active: active)
            guard active else { return }
            while !Task.isCancelled {
                do { try await Task.sleep(for: .seconds(300)) } catch { return }
                weather.refresh()
            }
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .background { store.requireFreshLaunch() }
        }
        .task(id: store.emailSignedIn && !store.accountChanging && scenePhase != .background) {
            if scenePhase != .background { await store.pollCloud() }
        }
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
                        case .mine: MineView(store: store)
                        case .create: PhotoFormView(store: store, mode: .create)
                        case .join(let threadID): PhotoFormView(store: store, mode: .join(threadID))
                        case .opening: OpeningJournalView()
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
    @Environment(WeatherPreference.self) private var weather
    let store: CurioStore
    @Environment(\.dynamicTypeSize) private var dynamicType
    @State private var screenWidth: CGFloat = 390

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                HStack(spacing: 7) {
                    Text("Stay Curious")
                        .font(.curio(.largeTitle, size: 42))
                        .foregroundStyle(Color.curioPencilBrown)
                        .lineLimit(1)
                        .minimumScaleFactor(0.65)
                        .accessibilityAddTraits(.isHeader)
                    if let forecast = weather.today {
                        Image(systemName: forecast.symbol)
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color.curioPencilBrown, Color(hex: 0xDFB150), Color.curioPencilBrown)
                            .font(.system(size: 24, weight: .medium, design: .rounded))
                            .fixedSize()
                            .accessibilityLabel("Today: \(forecast.description). Weather by Open-Meteo.")
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Button { store.path.append(.mine) } label: {
                    CurioPencilIcon.mine.image(size: 32)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Mine")
            }
            .padding(.horizontal, 22)
            .padding(.top, 8)

            TimelineView(.explicit(store.journalDeadlineUpdates)) { clock in
                ScrollView {
                    VStack(spacing: 18) {
                        ActiveJournals(store: store, now: clock.date)
                        CurioSegments(choices: DiscoverFilter.allCases, selection: Bindable(store).discoverFilter,
                                      label: "Discover source", title: \.localizedTitle)
                        invitations(at: clock.date)
                    }
                    .padding(.vertical, 8)
                }
                .safeAreaPadding(.bottom, 90)
            }
        }
        .onGeometryChange(for: CGFloat.self, of: { $0.size.width }) { screenWidth = $0 }
        .overlay(alignment: .bottomTrailing) {
            Button { store.path.append(.create) } label: {
                Image("CurioPencilCreateNew")
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.white)
                    .frame(width: 58, height: 58)
            }
            .buttonStyle(NewJournalButtonStyle())
            .accessibilityLabel("New journal")
            .padding(.trailing, 22)
            .padding(.bottom, 18)
        }
        .background(Color.curioCanvas.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }

    private func invitations(at now: Date) -> some View {
        let threads = store.discoverThreads(at: now)
        let columnCount = dynamicType.isAccessibilitySize ? 1 : 2
        let width = max(1, min(224, (screenWidth - 44 - CGFloat(columnCount - 1) * 14) / CGFloat(columnCount)))
        return Group {
            if threads.isEmpty {
                ContentUnavailableView {
                    Label("No open invitations", systemImage: "photo")
                        .font(.curio(.title2))
                } description: {
                    if store.discoverFilter == .following {
                        Text("People you follow have no open invitations right now.")
                            .font(.curio(.body))
                    }
                }
                .padding(.vertical, 24)
            } else {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 14, alignment: .top),
                                         count: columnCount), spacing: 18) {
                    ForEach(threads) { thread in
                        Button { store.open(thread) } label: {
                            ThreadPolaroid(store: store, thread: thread, width: width)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(.horizontal, 22)
    }
}

private struct NewJournalButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        let pressed = configuration.isPressed && !reduceMotion
        return ZStack {
            Circle()
                .fill(Color(hex: 0xDFB150))
                .offset(x: 1, y: 2)
            configuration.label
                .frame(width: 62, height: 62)
                .background(Color.curioPencilBrown, in: Circle())
                .overlay { Circle().strokeBorder(Color.curioCanvas, lineWidth: 2) }
                .brightness(configuration.isPressed ? -0.06 : 0)
                .offset(x: pressed ? 1 : -1, y: pressed ? 2 : -2)
        }
        .frame(width: 62, height: 62)
        .shadow(color: Color.curioPencilBrown.opacity(configuration.isPressed ? 0.12 : 0.25), radius: 3, y: 2)
        .frame(width: 66, height: 66)
        .contentShape(Circle())
        .animation(reduceMotion ? nil : .easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

private struct ActiveJournals: View {
    let store: CurioStore
    let now: Date
    @ScaledMetric(relativeTo: .subheadline) private var cardWidth = 110.0

    var body: some View {
        let threads = store.ongoingThreads(at: now)
        VStack(alignment: .leading, spacing: 8) {
            Text("Active")
                .font(.curio(.title2))
                .accessibilityAddTraits(.isHeader)
                .padding(.horizontal, 22)
            if threads.isEmpty {
                Text("Journals you create or join appear here while they’re open.")
                    .font(.curio(.subheadline))
                    .foregroundStyle(Color.curioSecondary)
                    .padding(.horizontal, 22)
            } else {
                ScrollView(.horizontal) {
                    LazyHStack(alignment: .top, spacing: 10) {
                        ForEach(threads) { thread in
                            let hasActivity = store.hasNewJournalActivity(thread)
                            Button { store.open(thread) } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    if let cover = thread.photos.first(where: { $0.userID == thread.creatorID }) {
                                        PhotoTile(photo: cover, name: "")
                                            .frame(height: 60)
                                            .clipShape(.rect(cornerRadius: 5))
                                            .accessibilityHidden(true)
                                    }
                                    Text(thread.prompt)
                                        .font(.curio(.subheadline))
                                        .lineLimit(2)
                                    Text(timerInterval: now...thread.expiresAt, countsDown: true)
                                        .font(.curio(.caption))
                                        .monospacedDigit()
                                        .foregroundStyle(Color.curioSecondary)
                                }
                                .padding(6)
                                .frame(width: min(190, cardWidth), alignment: .leading)
                                .background(Color.curioPaper, in: .rect(cornerRadius: 8))
                                .overlay { RoundedRectangle(cornerRadius: 8).strokeBorder(Color.curioEdge) }
                                .overlay(alignment: .topTrailing) {
                                    if hasActivity { JournalActivityDot().padding(9) }
                                }
                            }
                            .buttonStyle(.plain)
                            .accessibilityElement(children: .combine)
                            .accessibilityHint(hasActivity ? Text("New activity") : Text(""))
                        }
                    }
                    .padding(.horizontal, 22)
                }
            }
        }
        .foregroundStyle(Color.curioInk)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct JournalActivityDot: View {
    var body: some View {
        Circle()
            .fill(Color(hex: 0xDFB150))
            .overlay { Circle().strokeBorder(Color.curioInk, lineWidth: 1) }
            .frame(width: 10, height: 10)
            .accessibilityHidden(true)
            .allowsHitTesting(false)
    }
}

private enum ConnectionList: String, Identifiable, CaseIterable {
    case following = "Following", followers = "Followers"
    var id: String { rawValue }
}

struct MineView: View {
    let store: CurioStore
    @State private var connectionList: ConnectionList?
    private let columns = [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]

    var body: some View {
        TimelineView(.explicit(store.journalDeadlineUpdates)) { clock in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    MineProfileHeader(store: store)
                    HStack(spacing: 12) {
                        ForEach(ConnectionList.allCases) { list in
                            let incoming = list == .followers
                            Button { connectionList = list } label: {
                                VStack(spacing: 4) {
                                    Text(incoming && !store.supportsConnections ? "—" :
                                         String(incoming ? store.followerCount : store.followingCount))
                                        .font(.curio(.title2).bold())
                                    Text(list.rawValue).font(.curio(.subheadline))
                                }
                                .foregroundStyle(Color.curioInk)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.curioPaper, in: RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.plain)
                            .disabled(incoming && !store.supportsConnections)
                        }
                    }
                    if !store.supportsConnections {
                        Text("Followers and limited audiences need a server update.")
                            .font(.curio(.caption)).foregroundStyle(Color.curioSecondary)
                    }
                    CurioSegments(choices: MineFilter.allCases, selection: Bindable(store).mineFilter,
                                  label: "Thread role", title: { LocalizedStringKey($0.rawValue) })
                    MineSection(title: "Active", threads: store.mineThreads(saved: false, at: clock.date), store: store, archived: false, columns: columns)
                    MineSection(title: "Saved journals", threads: store.mineThreads(saved: true, at: clock.date), store: store, archived: true, columns: columns)
                    if !store.usesCloud { DemoControls(store: store) }
                }
                .padding(.horizontal, 22)
                .padding(.bottom, 24)
            }
        }
        .curioNavigationTitle("Mine")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) { SettingsAccountMenu(store: store) }
        }
        .sheet(item: $connectionList) { list in
            FollowingListView(list: list, store: store)
        }
    }
}

private struct FollowingListView: View {
    let list: ConnectionList
    private var incoming: Bool { list == .followers }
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
                        Text(query.isEmpty ? (incoming ? "No followers yet" : "No people followed yet") :
                             (query.trimmingCharacters(in: .whitespacesAndNewlines).count < 2 && store.usesCloud
                              ? "Enter at least two characters" : "No matching people"))
                    }
                    ForEach(people) { person in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(person.name).font(.curio(.headline))
                                if person.mutual {
                                    Label("Mutual", systemImage: "arrow.left.arrow.right")
                                        .font(.curio(.caption)).foregroundStyle(Color.curioPencilBrown)
                                }
                                Text(person.id).font(.curio(.caption)).foregroundStyle(.secondary)
                                    .lineLimit(1).truncationMode(.middle).textSelection(.enabled)
                            }
                            Spacer()
                            Button(person.following ? "Unfollow" : (person.follower == true ? "Follow Back" : "Follow")) {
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
                .refreshable { await load(query) }
                .searchable(text: $query, prompt: incoming ? "Search followers" : "Find people by name or ID")
            }
            .curioNavigationTitle(LocalizedStringKey(list.rawValue))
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
            let results = try await store.followingDirectory(query: currentQuery, incoming: incoming)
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
        .background(Color.curioAction, in: RoundedRectangle(cornerRadius: 16))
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
                        let hasActivity = store.hasNewJournalActivity(thread)
                        Button { store.open(thread) } label: {
                            ThreadPolaroid(store: store, thread: thread, archived: archived)
                                .overlay(alignment: .topTrailing) {
                                    if hasActivity { JournalActivityDot().padding(9) }
                                }
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint(hasActivity ? Text("New activity") : Text(""))
                    }
                }
            }
        }
    }
}

struct SettingsAccountMenu: View {
    @State private var showsWeather = false
    let store: CurioStore

    var body: some View {
        Menu {
            Button { showsWeather = true } label: {
                Label("Local weather", systemImage: "cloud.sun")
            }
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
        .sheet(isPresented: $showsWeather) { WeatherSettings() }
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
