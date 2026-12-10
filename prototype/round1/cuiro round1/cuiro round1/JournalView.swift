import SwiftUI

struct JournalView: View {
    let store: CurioStore
    let threadID: String

    var body: some View {
        if let thread = store.thread(id: threadID) {
            if store.isMember(of: thread) {
                MemberJournalContent(store: store, threadID: thread.id)
            } else {
                JournalInvitationCover(store: store, thread: thread)
            }
        } else {
            ContentUnavailableView("Journal unavailable", systemImage: "book.closed")
        }
    }
}

struct JournalCover: View {
    let store: CurioStore
    let thread: CurioThread

    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 3), spacing: 6) {
            ForEach(Array(thread.archivedCoverSlots.enumerated()), id: \.offset) { _, photo in
                if let photo {
                    PhotoTile(photo: photo, name: store.name(for: photo.userID))
                        .aspectRatio(1, contentMode: .fit)
                } else {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.secondarySystemGroupedBackground))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay(Image(systemName: "photo").foregroundStyle(.tertiary))
                }
            }
        }
        .padding(8)
        .background(.black, in: RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Nine-photo journal cover")
    }

}

extension CurioThread {
    var archivedCoverSlots: [CurioPhoto?] {
        let center = photos.first { $0.userID == creatorID }
        var others = photos.filter { $0.id != center?.id }.map(Optional.some)
        while others.count < 8 { others.append(nil) }
        others.insert(center, at: 4)
        return Array(others.prefix(9))
    }
}

struct ContributorList: View {
    let store: CurioStore
    let photos: [CurioPhoto]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Contributors")
                .font(.curio(.title2).bold())
            ForEach(photos) { photo in
                Label(store.name(for: photo.userID), systemImage: "person.crop.circle.fill")
            }
        }
    }
}

struct MemberJournalContent: View {
    let store: CurioStore
    let threadID: String

    var body: some View {
        Group {
            if store.usesCloud && store.openedDetail != threadID {
                ProgressView("Opening journal…")
            } else {
                JournalArtView(store: store, threadID: threadID)
            }
        }
        .task(id: threadID) { await store.openDetail(threadID) }
    }
}
