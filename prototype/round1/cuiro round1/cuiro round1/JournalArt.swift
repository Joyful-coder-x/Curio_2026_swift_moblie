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
                if editable, photo.userID == store.selectedUserID {
                    Button {
                        rotatePhoto(photo, threadID: thread.id)
                    } label: {
                        Image(systemName: "rotate.right")
                    }
                    .buttonStyle(.borderless)
                    .accessibilityLabel("Rotate your photo")
                }
            }
            artboard(photo, thread: thread, editable: editable)
        }
        .padding(8)
        .background(Color.white.opacity(0.55), in: RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(selectedPhotoOwner == photo.userID ? Color.curioSelected : Color.curioEdge, lineWidth: selectedPhotoOwner == photo.userID ? 2 : 1)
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
            ZStack {
                Color.white.opacity(0.5)
                PhotoTile(photo: photo, name: "")
                    .padding(side * 0.08)
                    .rotationEffect(photoRotation(for: photo, threadID: threadID))

                ForEach(store.journalMarks[threadID, default: []].filter { $0.photoOwner == photo.userID }) { mark in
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
            .clipped()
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

    private func rotatePhoto(_ photo: CurioPhoto, threadID: String) {
        guard photo.userID == store.selectedUserID else { return }
        let existing = store.journalMarks[threadID, default: []].last(where: { mark in
            guard mark.photoOwner == photo.userID, mark.author == store.selectedUserID else { return false }
            if case .note(_, let style, _) = mark.art { return style == "photo-rotation" }
            return false
        })
        let currentDegrees: Double
        if let existing, case let .note(text, _, _) = existing.art {
            currentDegrees = Double(text) ?? 0
        } else {
            currentDegrees = 0
        }
        var rotation = existing ?? JournalMark(
            id: UUID(),
            photoOwner: photo.userID,
            author: store.selectedUserID,
            art: .note(text: "0", style: "photo-rotation", rect: .zero)
        )
        rotation.art = .note(text: String(currentDegrees + 5), style: "photo-rotation", rect: .zero)
        store.saveMark(rotation, threadID: threadID)
    }

    private func resetTransientState() {
        activeInk = UUID()
        draftRect = nil
    }

    private func selectedMark(in thread: CurioThread) -> JournalMark? {
        guard let selectedMarkID else { return nil }
        return store.journalMarks[thread.id, default: []].first { $0.id == selectedMarkID }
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
                    Label("Select", systemImage: "cursorarrow")
                }
                .buttonStyle(.bordered)
                .tint(mode == .browse ? Color.curioSelected : Color.curioAction)

                Menu {
                    Button { mode = .note } label: { Label("Text box", systemImage: "character.textbox") }
                    Menu("Shape") {
                        Button { mode = .square } label: { Label("Square", systemImage: "square.fill") }
                        Button { mode = .rectangle } label: { Label("Rectangle", systemImage: "rectangle.fill") }
                    }
                    Button { mode = .sticker } label: { Label("Sticker", systemImage: "sparkles") }
                } label: {
                    Label("Insert", systemImage: "plus")
                }
                .buttonStyle(.borderedProminent)
                .tint(Color.curioAction)

                Button { mode = .ink } label: {
                    Label("Draw", systemImage: "pencil.tip")
                }
                .buttonStyle(.bordered)
                .tint(mode == .ink ? Color.curioSelected : Color.curioAction)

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
                Text("Drag to move · pinch corners to resize · twist to rotate")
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

    private func isBlock(_ mark: JournalMark) -> Bool {
        if case .block = mark.art { return true }
        return false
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

    var body: some View {
        JournalMarkArtwork(art: mark.art, side: side)
            .scaleEffect(mark.effectiveScale * magnification)
            .rotationEffect(mark.effectiveRotation + rotation)
            .offset(
                x: (mark.effectiveOffset.width + drag.width) * side,
                y: (mark.effectiveOffset.height + drag.height) * side
            )
            .overlay {
                if isSelected {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.blue, lineWidth: 2)
                        .overlay(alignment: .topTrailing) {
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 12, height: 12)
                                .offset(x: 6, y: -6)
                        }
                }
            }
            .contentShape(Rectangle())
            .allowsHitTesting(isOwner)
            .onTapGesture(perform: onSelect)
            .gesture(transformGesture)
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
            if style != "photo-rotation" {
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
