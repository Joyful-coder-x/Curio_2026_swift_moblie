import PencilKit
import SwiftUI
import UIKit

struct JournalMark: Codable, Identifiable {
    enum Art: Codable {
        case ink(data: Data, canvasWidth: CGFloat)
        case block(rect: CGRect, red: CGFloat, green: CGFloat, blue: CGFloat)
        case botanical(name: String, rect: CGRect)
        case sticker(name: String, assetName: String?, rect: CGRect)
        case note(text: String, style: String, rect: CGRect)
    }

    let id: UUID
    let photoOwner: String
    let author: String
    var art: Art
    var offsetX: CGFloat? = nil
    var offsetY: CGFloat? = nil
    var rotationDegrees: Double? = nil
    var scale: CGFloat? = nil

    var effectiveOffset: CGSize {
        CGSize(width: offsetX ?? 0, height: offsetY ?? 0)
    }

    var effectiveRotation: Angle {
        .degrees(rotationDegrees ?? 0)
    }

    var effectiveScale: CGFloat {
        max(0.25, min(4, scale ?? 1))
    }
}

enum PaintMode: String, CaseIterable, Identifiable {
    case browse = "Move"
    case ink = "Draw"
    case square = "Square"
    case rectangle = "Rectangle"
    case sticker = "Sticker"
    case note = "Note"

    var id: Self { self }

    var symbol: String {
        switch self {
        case .browse: "hand.draw"
        case .ink: "pencil.tip"
        case .square: "square.fill"
        case .rectangle: "rectangle.fill"
        case .sticker: "sparkles"
        case .note: "note.text"
        }
    }
}

struct JournalArtView: View {
    let store: CurioStore
    let threadID: String
    @State private var selectedPhotoOwner = ""
    @State private var mode = PaintMode.browse
    @State private var activeInk = UUID()
    @State private var paint = Color.brown
    @State private var stickerID = "spanish-jasmine"
    @State private var noteStyle = "paper"
    @State private var noteDraft = ""
    @State private var showsNoteComposer = false
    @State private var draftRect: CGRect?
    @State private var selectedMarkID: UUID?
    @State private var scrollIndex = 0

    var body: some View {
        if let thread = store.thread(id: threadID), store.isMember(of: thread) {
            TimelineView(.periodic(from: .now, by: 1)) { clock in
                let editable = clock.date < thread.expiresAt
                ScrollViewReader { scrollProxy in
                    ZStack(alignment: .leading) {
                        ScrollView {
                            VStack(alignment: .leading, spacing: 22) {
                                JournalPageHeader(store: store, thread: thread)
                                photoSpine(thread: thread, editable: editable)
                                Text(editable ? "Use the left scroll handle to move the page while editing." : "This saved journal is read-only.")
                                    .font(.footnote)
                                    .foregroundStyle(Color.curioSecondary)
                                    .frame(maxWidth: .infinity, alignment: .center)
                                    .padding(.bottom, 36)
                            }
                            .padding(.horizontal, 18)
                            .padding(.top, 18)
                            .background {
                                JournalPaperBackground(appearance: thread.appearance)
                            }
                        }
                        .scrollDisabled(editable)

                        if editable {
                            JournalScrollRail(count: thread.photos.count, selectedIndex: $scrollIndex) { index in
                                guard thread.photos.indices.contains(index) else { return }
                                withAnimation(.snappy) {
                                    scrollProxy.scrollTo(thread.photos[index].id, anchor: .center)
                                }
                            }
                            .padding(.leading, 4)
                        }
                    }
                }
                .safeAreaInset(edge: .bottom, spacing: 0) {
                    if editable {
                        JournalToolShelf(
                            mode: $mode,
                            paint: $paint,
                            stickerID: $stickerID,
                            noteStyle: $noteStyle,
                            stickerChoices: thread.appearance.themeID.stickerChoices,
                            selectedMark: selectedMark(in: thread),
                            onAddNote: { showsNoteComposer = true },
                            onDelete: deleteSelectedMark,
                            onBringFront: bringSelectedMarkToFront,
                            onSendBack: sendSelectedMarkToBack,
                            onRecolor: recolorSelectedMark
                        )
                    }
                }
                .onChange(of: editable) {
                    if !editable { mode = .browse; selectedMarkID = nil; resetTransientState() }
                }
                .sheet(isPresented: $showsNoteComposer) {
                    JournalNoteComposer(text: $noteDraft, style: noteStyle) {
                        addNote(to: thread)
                        showsNoteComposer = false
                    }
                }
            }
            .navigationTitle("Journal")
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: mode) {
                if mode != .browse { selectedMarkID = nil }
                resetTransientState()
            }
            .onAppear {
                if selectedPhotoOwner.isEmpty {
                    selectedPhotoOwner = thread.photos.first?.userID ?? ""
                }
            }
        } else if let thread = store.thread(id: threadID) {
            JournalInvitationCover(store: store, thread: thread)
        } else {
            ContentUnavailableView("Journal unavailable", systemImage: "book.closed")
        }
    }

    @ViewBuilder
    private func photoSpine(thread: CurioThread, editable: Bool) -> some View {
        if thread.appearance.layoutID == .twoColumn {
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], alignment: .leading, spacing: 18) {
                ForEach(Array(thread.photos.enumerated()), id: \.element.id) { index, photo in
                    photoSection(photo, index: index, thread: thread, editable: editable)
                        .id(photo.id)
                }
            }
        } else {
            LazyVStack(spacing: 22) {
                ForEach(Array(thread.photos.enumerated()), id: \.element.id) { index, photo in
                    HStack {
                        if leadingSpacer(for: index, appearance: thread.appearance) { Spacer(minLength: 42) }
                        photoSection(photo, index: index, thread: thread, editable: editable)
                            .frame(maxWidth: index == 0 ? .infinity : 310)
                        if !leadingSpacer(for: index, appearance: thread.appearance) { Spacer(minLength: index == 0 ? 0 : 42) }
                    }
                    .id(photo.id)
                }
            }
        }
    }

    private func photoSection(
        _ photo: CurioPhoto,
        index: Int,
        thread: CurioThread,
        editable: Bool
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(index == 0 ? "Creator · \(store.name(for: photo.userID))" : "\(index + 1) · \(store.name(for: photo.userID))")
                    .font(.caption.bold())
                Spacer()
                if selectedPhotoOwner == photo.userID && editable {
                    Label("Editing here", systemImage: "pencil.circle.fill")
                        .font(.caption2)
                        .foregroundStyle(Color.curioSelected)
                }
            }
            artboard(photo, thread: thread, editable: editable)
        }
        .contentShape(RoundedRectangle(cornerRadius: 16))
        .onTapGesture {
            guard editable else { return }
            if selectedPhotoOwner != photo.userID {
                selectedMarkID = nil
            }
            selectedPhotoOwner = photo.userID
            resetTransientState()
        }
    }

    private func artboard(_ photo: CurioPhoto, thread: CurioThread, editable: Bool) -> some View {
        GeometryReader { geometry in
            let side = geometry.size.width
            let selected = selectedPhotoOwner == photo.userID
            let inkID = activeInk
            JournalPhotoEditor(
                photo: photo,
                side: side,
                scale: photoScale(for: photo, threadID: threadID),
                rotation: photoRotation(for: photo, threadID: threadID),
                isSelected: editable && selected && mode == .browse && selectedMarkID == nil && photo.userID == store.selectedUserID,
                canEdit: editable && photo.userID == store.selectedUserID,
                onSelect: {
                    selectedPhotoOwner = photo.userID
                    selectedMarkID = nil
                    mode = .browse
                },
                onTransform: { scale, rotation in
                    savePhotoTransform(photo, scale: scale, rotation: rotation, threadID: thread.id)
                }
            ) {
                ForEach(store.journalMarks[threadID, default: []].filter { $0.photoOwner == photo.userID && !isPhotoProperty($0) }) { mark in
                    if !(editable && selected && mode == .ink && mark.id == activeInk) {
                        JournalMarkView(
                            mark: mark,
                            side: side,
                            isOwner: editable && selected && mode == .browse && mark.author == store.selectedUserID,
                            isSelected: selectedMarkID == mark.id,
                            onSelect: { selectedMarkID = mark.id },
                            onUpdate: { store.saveMark($0, threadID: threadID) }
                        )
                    }
                }

                if editable && selected && mode == .ink {
                    JournalInkCanvas { data, width in
                        store.saveMark(
                            JournalMark(
                                id: inkID,
                                photoOwner: photo.userID,
                                author: store.selectedUserID,
                                art: .ink(data: data, canvasWidth: width)
                            ),
                            threadID: threadID
                        )
                    }
                    .id(inkID)
                } else if editable && selected && mode == .square || editable && selected && mode == .rectangle || editable && selected && mode == .sticker {
                    if let draftRect {
                        JournalMarkArtwork(art: draftArtwork(rect: draftRect, theme: thread.appearance.themeID), side: side)
                    }
                    Color.clear
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 1)
                                .onChanged { draftRect = dragRect($0, side: side) }
                                .onEnded { value in
                                    let rect = dragRect(value, side: side)
                                    draftRect = nil
                                    guard rect.width > 0.02, rect.height > 0.02 else { return }
                                    store.saveMark(
                                        JournalMark(
                                            id: UUID(),
                                            photoOwner: photo.userID,
                                            author: store.selectedUserID,
                                            art: draftArtwork(rect: rect, theme: thread.appearance.themeID)
                                        ),
                                        threadID: threadID
                                    )
                                }
                        )
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }

    private func leadingSpacer(for index: Int, appearance: JournalAppearanceSnapshot) -> Bool {
        guard index > 0 else { return false }
        switch appearance.layoutID {
        case .alternating: return index.isMultiple(of: 2)
        case .leftAligned: return false
        case .rightAligned: return true
        case .twoColumn: return false
        case .organic:
            var generator = SeededJournalGenerator(seed: appearance.layoutSeed &+ UInt64(index))
            return generator.next().isMultiple(of: 2)
        }
    }

    private func dragRect(_ value: DragGesture.Value, side: CGFloat) -> CGRect {
        func unit(_ point: CGFloat) -> CGFloat { min(1, max(0, point / max(1, side))) }
        let x = unit(value.startLocation.x)
        let y = unit(value.startLocation.y)
        var dx = unit(value.location.x) - x
        var dy = unit(value.location.y) - y
        if mode == .square {
            let length = min(abs(dx), abs(dy))
            dx = dx < 0 ? -length : length
            dy = dy < 0 ? -length : length
        }
        return CGRect(x: min(x, x + dx), y: min(y, y + dy), width: abs(dx), height: abs(dy))
    }

    private func draftArtwork(rect: CGRect, theme: JournalThemeID) -> JournalMark.Art {
        if mode == .sticker {
            let choice = theme.stickerChoices.first { $0.id == stickerID } ?? theme.stickerChoices[0]
            return .sticker(name: choice.id, assetName: choice.assetName, rect: rect)
        }
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        UIColor(paint).getRed(&red, green: &green, blue: &blue, alpha: nil)
        return .block(rect: rect, red: red, green: green, blue: blue)
    }

    private func addNote(to thread: CurioThread) {
        let text = noteDraft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty,
              let owner = selectedPhotoOwner.isEmpty ? thread.photos.first?.userID : selectedPhotoOwner else { return }
        store.saveMark(
            JournalMark(
                id: UUID(),
                photoOwner: owner,
                author: store.selectedUserID,
                art: .note(text: text, style: noteStyle, rect: CGRect(x: 0.18, y: 0.62, width: 0.64, height: 0.22))
            ),
            threadID: threadID
        )
        noteDraft = ""
        mode = .browse
    }

    private func photoRotation(for photo: CurioPhoto, threadID: String) -> Angle {
        guard let mark = store.journalMarks[threadID, default: []].last(where: { mark in
            guard mark.photoOwner == photo.userID, mark.author == photo.userID else { return false }
            if case .note(_, let style, _) = mark.art {
                return style == "photo-rotation"
            }
            return false
        }), case let .note(text, _, _) = mark.art else { return .zero }
        return .degrees(Double(text) ?? 0)
    }

    private func photoScale(for photo: CurioPhoto, threadID: String) -> CGFloat {
        guard let mark = store.journalMarks[threadID, default: []].last(where: { mark in
            guard mark.photoOwner == photo.userID, mark.author == photo.userID else { return false }
            if case .note(_, let style, _) = mark.art { return style == "photo-scale" }
            return false
        }), case let .note(text, _, _) = mark.art else { return 1 }
        return max(0.4, min(1.6, CGFloat(Double(text) ?? 1)))
    }

    private func savePhotoTransform(_ photo: CurioPhoto, scale: CGFloat, rotation: Angle, threadID: String) {
        guard photo.userID == store.selectedUserID else { return }
        savePhotoProperty(photo, style: "photo-rotation", value: String(rotation.degrees), threadID: threadID)
        savePhotoProperty(photo, style: "photo-scale", value: String(Double(scale)), threadID: threadID)
    }

    private func savePhotoProperty(_ photo: CurioPhoto, style: String, value: String, threadID: String) {
        let existing = store.journalMarks[threadID, default: []].last(where: { mark in
            guard mark.photoOwner == photo.userID, mark.author == store.selectedUserID else { return false }
            if case .note(_, let savedStyle, _) = mark.art { return savedStyle == style }
            return false
        })
        var property = existing ?? JournalMark(
            id: UUID(),
            photoOwner: photo.userID,
            author: store.selectedUserID,
            art: .note(text: value, style: style, rect: .zero)
        )
        property.art = .note(text: value, style: style, rect: .zero)
        store.saveMark(property, threadID: threadID)
    }

    private func resetTransientState() {
        activeInk = UUID()
        draftRect = nil
    }

    private func selectedMark(in thread: CurioThread) -> JournalMark? {
        guard let selectedMarkID else { return nil }
        return store.journalMarks[thread.id, default: []].first { $0.id == selectedMarkID }
    }

    private func isPhotoProperty(_ mark: JournalMark) -> Bool {
        guard case .note(_, let style, _) = mark.art else { return false }
        return style == "photo-rotation" || style == "photo-scale"
    }

    private func deleteSelectedMark() {
        guard let selectedMarkID else { return }
        store.deleteMark(id: selectedMarkID, threadID: threadID)
        self.selectedMarkID = nil
    }

    private func bringSelectedMarkToFront() {
        guard let selectedMarkID else { return }
        store.moveMarkToFront(id: selectedMarkID, threadID: threadID)
    }

    private func sendSelectedMarkToBack() {
        guard let selectedMarkID else { return }
        store.sendMarkToBack(id: selectedMarkID, threadID: threadID)
    }

    private func recolorSelectedMark(_ color: Color) {
        guard let selectedMarkID,
              var mark = store.journalMarks[threadID, default: []].first(where: { $0.id == selectedMarkID }),
              case let .block(rect, _, _, _) = mark.art else { return }
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        UIColor(color).getRed(&red, green: &green, blue: &blue, alpha: nil)
        mark.art = .block(rect: rect, red: red, green: green, blue: blue)
        store.saveMark(mark, threadID: threadID)
    }
}

struct JournalScrollRail: View {
    let count: Int
    @Binding var selectedIndex: Int
    let onSelect: (Int) -> Void

    var body: some View {
        GeometryReader { geometry in
            let thumbSize: CGFloat = 34
            let travel = max(1, geometry.size.height - thumbSize)
            ZStack(alignment: .top) {
                Capsule()
                    .fill(Color.curioEdge.opacity(0.8))
                    .frame(width: 8)
                    .frame(maxHeight: .infinity)

                Circle()
                    .fill(Color.curioAction)
                    .frame(width: thumbSize, height: thumbSize)
                    .overlay {
                        Image(systemName: "arrow.up.and.down")
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                    }
                    .offset(y: thumbOffset(travel: travel))
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                let position = min(travel, max(0, value.location.y - thumbSize / 2))
                                let progress = position / travel
                                let index = min(max(0, count - 1), Int((progress * CGFloat(max(0, count - 1))).rounded()))
                                guard index != selectedIndex else { return }
                                selectedIndex = index
                                onSelect(index)
                            }
                    )
            }
            .frame(maxWidth: .infinity)
        }
        .frame(width: 38, height: 220)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Journal page scroll")
        .accessibilityValue("Section \(min(selectedIndex + 1, max(1, count))) of \(max(1, count))")
        .accessibilityAdjustableAction { direction in
            let next = direction == .increment ? selectedIndex + 1 : selectedIndex - 1
            let clamped = min(max(0, count - 1), max(0, next))
            selectedIndex = clamped
            onSelect(clamped)
        }
    }

    private func thumbOffset(travel: CGFloat) -> CGFloat {
        guard count > 1 else { return 0 }
        return travel * CGFloat(selectedIndex) / CGFloat(count - 1)
    }
}

struct JournalPageHeader: View {
    let store: CurioStore
    let thread: CurioThread

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(thread.appearance.themeID.title)
                .font(.caption.bold())
                .foregroundStyle(Color(journalHex: thread.appearance.themeID.accentHex))
            Text(thread.prompt)
                .font(.largeTitle.bold())
                .foregroundStyle(Color.curioInk)
            Text("Started by \(store.name(for: thread.creatorID)) · \(thread.photos.count)/9 photos")
                .font(.subheadline)
                .foregroundStyle(Color.curioSecondary)
        }
    }
}

struct JournalToolShelf: View {
    @Binding var mode: PaintMode
    @Binding var paint: Color
    @Binding var stickerID: String
    @Binding var noteStyle: String
    let stickerChoices: [JournalStickerChoice]
    let selectedMark: JournalMark?
    let onAddNote: () -> Void
    let onDelete: () -> Void
    let onBringFront: () -> Void
    let onSendBack: () -> Void
    let onRecolor: (Color) -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 12) {
                Button { mode = .browse } label: {
                    toolLabel("Select", icon: "cursorarrow", active: mode == .browse)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(mode == .browse ? .isSelected : [])

                Menu {
                    Button { mode = .note } label: { Label("Text box", systemImage: "character.textbox") }
                    Menu("Shape") {
                        Button { mode = .square } label: { Label("Square", systemImage: "square.fill") }
                        Button { mode = .rectangle } label: { Label("Rectangle", systemImage: "rectangle.fill") }
                    }
                    Button { mode = .sticker } label: { Label("Sticker", systemImage: "sparkles") }
                } label: {
                    toolLabel("Insert", icon: "plus", active: isInsertActive)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(isInsertActive ? .isSelected : [])

                Button { mode = .ink } label: {
                    toolLabel("Draw", icon: "pencil.tip", active: mode == .ink)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(mode == .ink ? .isSelected : [])

                Spacer()
            }
            .padding(.horizontal)

            if let selectedMark {
                HStack(spacing: 12) {
                    if isBlock(selectedMark) {
                        ColorPicker("Fill", selection: $paint, supportsOpacity: false)
                            .labelsHidden()
                            .onChange(of: paint) { onRecolor(paint) }
                    }
                    Button("Back", systemImage: "square.2.layers.3d.bottom.filled", action: onSendBack)
                    Button("Front", systemImage: "square.2.layers.3d.top.filled", action: onBringFront)
                    Spacer()
                    Button("Delete", systemImage: "trash", role: .destructive, action: onDelete)
                }
                .font(.caption)
                .padding(.horizontal)
                .accessibilityElement(children: .contain)
                Text("Drag to move · drag a blue corner to resize · drag the top circle to rotate")
                    .font(.caption2)
                    .foregroundStyle(Color.curioSecondary)
            }

            if mode == .square || mode == .rectangle {
                ColorPicker("Fill color", selection: $paint, supportsOpacity: false)
                    .padding(.horizontal)
            } else if mode == .sticker {
                ScrollView(.horizontal) {
                    HStack(spacing: 10) {
                        ForEach(stickerChoices) { choice in
                            Button { stickerID = choice.id } label: {
                                JournalStickerImage(name: choice.id, assetName: choice.assetName)
                                    .frame(width: 44, height: 44)
                                    .padding(4)
                                    .background(stickerID == choice.id ? Color.curioSent : Color.clear, in: RoundedRectangle(cornerRadius: 8))
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(choice.label)
                        }
                    }
                    .padding(.horizontal)
                }
                .scrollIndicators(.hidden)
            } else if mode == .note {
                HStack(spacing: 10) {
                    Picker("Note style", selection: $noteStyle) {
                        Text("Paper").tag("paper")
                        Text("Tape").tag("tape")
                        Text("Label").tag("label")
                    }
                    .pickerStyle(.segmented)

                    Button("Write note", action: onAddNote)
                        .buttonStyle(.borderedProminent)
                        .tint(Color.curioAction)
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical, 10)
        .background(.regularMaterial)
    }

    private var isInsertActive: Bool {
        mode == .note || mode == .square || mode == .rectangle || mode == .sticker
    }

    private func toolLabel(_ title: String, icon: String, active: Bool) -> some View {
        let accent = Color.curioAction
        let surface = Color(uiColor: .systemBackground)
        return Label(title, systemImage: icon)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(active ? surface : accent)
            .padding(.horizontal, 12)
            .frame(minHeight: 44)
            .background(active ? accent : surface, in: RoundedRectangle(cornerRadius: 10))
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .strokeBorder(accent, lineWidth: 1)
            }
    }

    private func isBlock(_ mark: JournalMark) -> Bool {
        if case .block = mark.art { return true }
        return false
    }
}

struct JournalPhotoEditor<Artwork: View>: View {
    let photo: CurioPhoto
    let side: CGFloat
    let scale: CGFloat
    let rotation: Angle
    let isSelected: Bool
    let canEdit: Bool
    let onSelect: () -> Void
    let onTransform: (CGFloat, Angle) -> Void
    @ViewBuilder let artwork: () -> Artwork
    @GestureState private var liveScale: CGFloat?
    @GestureState private var liveRotation = Angle.zero

    @Namespace private var photoCoordinates

    var body: some View {
        let photoSide = side * 0.9 * (liveScale ?? scale)
        let displayedRotation = rotation + liveRotation

        ZStack {
            ZStack {
                PhotoTile(photo: photo, name: "")
                    .frame(width: photoSide, height: photoSide)
                    .rotationEffect(displayedRotation)
                    .allowsHitTesting(canEdit)
                    .onTapGesture(perform: onSelect)
                artwork()
            }
            .frame(width: side, height: side)
            .clipped()

            if isSelected {
                selectionControls(photoSide: photoSide)
                    .frame(width: side, height: side)
                    .rotationEffect(displayedRotation)
            }
        }
        .frame(width: side, height: side)
        .coordinateSpace(name: photoCoordinates)
    }

    private func selectionControls(photoSide: CGFloat) -> some View {
        let center = side / 2
        let inset = center - photoSide / 2
        let far = center + photoSide / 2

        return ZStack {
            Rectangle()
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: photoSide, height: photoSide)
                .position(x: center, y: center)
                .allowsHitTesting(false)

            Path { path in
                path.move(to: CGPoint(x: center, y: inset))
                path.addLine(to: CGPoint(x: center, y: inset - 24))
            }
            .stroke(Color.blue, lineWidth: 2)
            .allowsHitTesting(false)

            handle.position(x: inset, y: inset)
            handle.position(x: far, y: inset)
            handle.position(x: inset, y: far)
            handle
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
                .highPriorityGesture(resizeGesture)
                .position(x: far, y: far)

            Circle()
                .fill(.white)
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: 18, height: 18)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
                .highPriorityGesture(rotationGesture)
                .position(x: center, y: inset - 32)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Selected photo")
        .accessibilityHint("The photo center is locked. Drag the lower-right handle to resize or the top handle to rotate.")
    }

    private var handle: some View {
        Rectangle()
            .fill(.white)
            .stroke(Color.blue, lineWidth: 2)
            .frame(width: 16, height: 16)
    }

    private var resizeGesture: some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .named(photoCoordinates))
            .updating($liveScale) { value, state, _ in
                state = resizedScale(for: value.translation)
            }
            .onEnded { value in
                onTransform(resizedScale(for: value.translation), rotation)
            }
    }

    private func resizedScale(for translation: CGSize) -> CGFloat {
        let diagonal = rotation.radians + .pi / 4
        let outwardTravel = translation.width * cos(diagonal) + translation.height * sin(diagonal)
        let cornerRadius = side * 0.9 / sqrt(2)
        let sensitivity: CGFloat = 1.1
        return min(1.6, max(0.4, scale + sensitivity * outwardTravel / cornerRadius))
    }

    private var rotationGesture: some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .named(photoCoordinates))
            .updating($liveRotation) { value, state, _ in
                state = angle(from: value.startLocation, to: value.location)
            }
            .onEnded { value in
                onTransform(scale, rotation + angle(from: value.startLocation, to: value.location))
            }
    }

    private func angle(from start: CGPoint, to end: CGPoint) -> Angle {
        let center = CGPoint(x: side / 2, y: side / 2)
        return .radians(
            atan2(end.y - center.y, end.x - center.x)
                - atan2(start.y - center.y, start.x - center.x)
        )
    }
}

struct JournalMarkView: View {
    let mark: JournalMark
    let side: CGFloat
    let isOwner: Bool
    let isSelected: Bool
    let onSelect: () -> Void
    let onUpdate: (JournalMark) -> Void
    @GestureState private var drag = CGSize.zero
    @GestureState private var magnification: CGFloat = 1
    @GestureState private var rotation = Angle.zero
    @GestureState private var handleScale: CGFloat = 1
    @GestureState private var handleRotation = Angle.zero

    @Namespace private var markCoordinates

    var body: some View {
        let rect = selectionRect
        ZStack {
            JournalMarkArtwork(art: mark.art, side: side)
                .allowsHitTesting(false)
            Color.clear
                .frame(width: max(44, rect.width * side), height: max(44, rect.height * side))
                .contentShape(Rectangle())
                .position(x: rect.midX * side, y: rect.midY * side)
            if isSelected {
                selectionControls
            }
        }
            .frame(width: side, height: side)
            .scaleEffect(
                mark.effectiveScale * magnification * handleScale,
                anchor: UnitPoint(x: selectionRect.minX, y: selectionRect.minY)
            )
            .rotationEffect(
                mark.effectiveRotation + rotation + handleRotation,
                anchor: UnitPoint(x: selectionRect.midX, y: selectionRect.midY)
            )
            .offset(
                x: (mark.effectiveOffset.width + drag.width) * side,
                y: (mark.effectiveOffset.height + drag.height) * side
            )
            .allowsHitTesting(isOwner)
            .onTapGesture(perform: onSelect)
            .gesture(transformGesture)
            .coordinateSpace(name: markCoordinates)
    }

    private var selectionControls: some View {
        let rect = selectionRect
        let left = rect.minX * side
        let right = rect.maxX * side
        let top = rect.minY * side
        let bottom = rect.maxY * side
        let centerX = rect.midX * side
        return ZStack {
            RoundedRectangle(cornerRadius: 4)
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: centerX, y: rect.midY * side)

            Path { path in
                path.move(to: CGPoint(x: centerX, y: top))
                path.addLine(to: CGPoint(x: centerX, y: top - 24))
            }
            .stroke(Color.blue, lineWidth: 2)

            selectionHandle.position(x: left, y: top)
            selectionHandle.position(x: right, y: top)
            selectionHandle.position(x: left, y: bottom)
            selectionHandle
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
                .highPriorityGesture(resizeHandleGesture)
                .position(x: right, y: bottom)

            Circle()
                .fill(.white)
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: 18, height: 18)
                .position(x: centerX, y: top - 32)
                .highPriorityGesture(rotationHandleGesture)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Selected journal object")
        .accessibilityHint("Drag the object to move it. Drag the lower-right handle to resize, or the top handle to rotate.")
    }

    private var selectionHandle: some View {
        Rectangle()
            .fill(.white)
            .stroke(Color.blue, lineWidth: 2)
            .frame(width: 16, height: 16)
    }

    private var selectionRect: CGRect {
        switch mark.art {
        case .block(let rect, _, _, _), .botanical(_, let rect), .sticker(_, _, let rect), .note(_, _, let rect):
            return rect
        case let .ink(data, canvasWidth):
            let canvas = CGRect(x: 0, y: 0, width: canvasWidth, height: canvasWidth)
            if canvasWidth > 0, let drawing = try? PKDrawing(data: data) {
                let bounds = drawing.bounds.insetBy(dx: -6, dy: -6).intersection(canvas)
                if !bounds.isEmpty {
                    return bounds.applying(CGAffineTransform(scaleX: 1 / canvasWidth, y: 1 / canvasWidth))
                }
            }
            return CGRect(x: 0.05, y: 0.05, width: 0.9, height: 0.9)
        }
    }

    private var resizeHandleGesture: some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .named(markCoordinates))
            .updating($handleScale) { value, state, _ in
                state = resizedScale(for: value.translation) / mark.effectiveScale
            }
            .onEnded { value in
                var updated = mark
                updated.scale = resizedScale(for: value.translation)
                onUpdate(updated)
            }
    }

    private func resizedScale(for translation: CGSize) -> CGFloat {
        let rect = selectionRect
        let diagonal = CGVector(dx: rect.width * side, dy: rect.height * side)
        let length = hypot(diagonal.dx, diagonal.dy)
        let direction = atan2(diagonal.dy, diagonal.dx) + mark.effectiveRotation.radians
        let travel = translation.width * cos(direction) + translation.height * sin(direction)
        return min(4, max(0.25, mark.effectiveScale + 1.1 * travel / max(44, length)))
    }

    private var rotationHandleGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .updating($handleRotation) { value, state, _ in
                state = rotationDelta(from: value.startLocation, to: value.location)
            }
            .onEnded { value in
                var updated = mark
                updated.rotationDegrees = (mark.rotationDegrees ?? 0) + rotationDelta(from: value.startLocation, to: value.location).degrees
                onUpdate(updated)
            }
    }

    private func rotationDelta(from start: CGPoint, to end: CGPoint) -> Angle {
        let center = CGPoint(x: selectionRect.midX * side, y: selectionRect.midY * side)
        let startAngle = atan2(start.y - center.y, start.x - center.x)
        let endAngle = atan2(end.y - center.y, end.x - center.x)
        return .radians(endAngle - startAngle)
    }

    private var transformGesture: some Gesture {
        SimultaneousGesture(
            DragGesture()
                .updating($drag) { value, state, _ in
                    guard isSelected else { return }
                    state = CGSize(width: value.translation.width / max(1, side), height: value.translation.height / max(1, side))
                }
                .onEnded { value in
                    guard isSelected else { onSelect(); return }
                    var updated = mark
                    updated.offsetX = mark.effectiveOffset.width + value.translation.width / max(1, side)
                    updated.offsetY = mark.effectiveOffset.height + value.translation.height / max(1, side)
                    onUpdate(updated)
                },
            SimultaneousGesture(
                MagnifyGesture()
                    .updating($magnification) { value, state, _ in
                        guard isSelected else { return }
                        state = value.magnification
                    }
                    .onEnded { value in
                        guard isSelected else { return }
                        var updated = mark
                        updated.scale = max(0.25, min(4, mark.effectiveScale * value.magnification))
                        onUpdate(updated)
                    },
                RotateGesture()
                    .updating($rotation) { value, state, _ in
                        guard isSelected else { return }
                        state = value.rotation
                    }
                    .onEnded { value in
                        guard isSelected else { return }
                        var updated = mark
                        updated.rotationDegrees = (mark.rotationDegrees ?? 0) + value.rotation.degrees
                        onUpdate(updated)
                    }
            )
        )
    }
}

struct JournalMarkArtwork: View {
    let art: JournalMark.Art
    let side: CGFloat

    var body: some View {
        switch art {
        case let .block(rect, red, green, blue):
            Rectangle()
                .fill(Color(red: Double(red), green: Double(green), blue: Double(blue)))
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: rect.midX * side, y: rect.midY * side)
        case let .botanical(name, rect):
            JournalStickerImage(name: name, assetName: "plant-\(name)")
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: rect.midX * side, y: rect.midY * side)
        case let .sticker(name, assetName, rect):
            JournalStickerImage(name: name, assetName: assetName)
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: rect.midX * side, y: rect.midY * side)
        case let .note(text, style, rect):
            if style != "photo-rotation" && style != "photo-scale" {
                Text(text)
                    .font(style == "label" ? .caption.bold() : .body)
                    .foregroundStyle(Color.curioInk)
                    .multilineTextAlignment(.leading)
                    .padding(8)
                    .frame(width: rect.width * side, height: rect.height * side, alignment: .topLeading)
                    .background(noteColor(style), in: RoundedRectangle(cornerRadius: style == "label" ? 14 : 4))
                    .position(x: rect.midX * side, y: rect.midY * side)
            }
        case let .ink(data, canvasWidth):
            if let drawing = try? PKDrawing(data: data), canvasWidth > 0 {
                let bounds = CGRect(x: 0, y: 0, width: canvasWidth, height: canvasWidth)
                Image(uiImage: drawing.image(from: bounds, scale: 2))
                    .resizable()
                    .scaledToFit()
            }
        }
    }

    private func noteColor(_ style: String) -> Color {
        switch style {
        case "pink": Color(hex: 0xF4CAD7)
        case "label": Color(hex: 0xD8E5D0)
        default: Color(hex: 0xFFF0A8)
        }
    }
}

struct JournalStickerImage: View {
    let name: String
    let assetName: String?

    var body: some View {
        if let assetName, UIImage(named: assetName) != nil {
            Image(assetName).resizable().scaledToFit()
        } else {
            Image(systemName: name).resizable().scaledToFit().foregroundStyle(Color.curioAction)
        }
    }
}

struct JournalNoteComposer: View {
    @Binding var text: String
    let style: String
    let onDone: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Write your note")
                    .font(.title2.bold())
                TextEditor(text: $text)
                    .padding(8)
                    .background(Color.curioPaper, in: RoundedRectangle(cornerRadius: 12))
                    .frame(minHeight: 180)
                Text("After Done, the note text and style are fixed. You can still move, rotate and resize it.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            .padding()
            .navigationTitle("New note")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", action: onDone)
                        .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

struct JournalInvitationCover: View {
    let store: CurioStore
    let thread: CurioThread

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                Text(thread.appearance.themeID.title)
                    .font(.caption.bold())
                if let creatorPhoto = thread.photos.first(where: { $0.userID == thread.creatorID }) {
                    PhotoTile(photo: creatorPhoto, name: store.name(for: thread.creatorID))
                        .aspectRatio(1, contentMode: .fit)
                        .padding(12)
                        .background(Color.white.opacity(0.65), in: RoundedRectangle(cornerRadius: 18))
                }
                Text(thread.prompt)
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                Label("Join with one photo to open the shared journal", systemImage: "lock.fill")
                    .font(.subheadline)
                    .foregroundStyle(Color.curioSecondary)
            }
            .padding(22)
        }
        .background { JournalPaperBackground(appearance: thread.appearance).ignoresSafeArea() }
        .navigationTitle("Invitation")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct JournalInkCanvas: UIViewRepresentable {
    let changed: (Data, CGFloat) -> Void

    func makeCoordinator() -> Coordinator { Coordinator(changed: changed) }

    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = InkSurface()
        canvas.backgroundColor = .clear
        canvas.isOpaque = false
        canvas.drawingPolicy = .anyInput
        canvas.isScrollEnabled = false
        canvas.overrideUserInterfaceStyle = .light
        canvas.delegate = context.coordinator
        return canvas
    }

    func updateUIView(_ canvas: PKCanvasView, context: Context) {}

    static func dismantleUIView(_ canvas: PKCanvasView, coordinator: Coordinator) {
        canvas.delegate = nil
        (canvas as? InkSurface)?.closePicker()
    }

    final class InkSurface: PKCanvasView {
        let picker = PKToolPicker()

        override func didMoveToWindow() {
            super.didMoveToWindow()
            guard window != nil else { closePicker(); return }
            picker.addObserver(self)
            picker.setVisible(true, forFirstResponder: self)
            becomeFirstResponder()
        }

        func closePicker() {
            picker.setVisible(false, forFirstResponder: self)
            picker.removeObserver(self)
        }
    }

    final class Coordinator: NSObject, PKCanvasViewDelegate {
        let changed: (Data, CGFloat) -> Void

        init(changed: @escaping (Data, CGFloat) -> Void) {
            self.changed = changed
        }

        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            guard canvasView.bounds.width > 0 else { return }
            changed(canvasView.drawing.dataRepresentation(), canvasView.bounds.width)
        }
    }
}

struct SeededJournalGenerator {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed == 0 ? 0x9E3779B97F4A7C15 : seed
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58476D1CE4E5B9
        value = (value ^ (value >> 27)) &* 0x94D049BB133111EB
        return value ^ (value >> 31)
    }
}
