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
    var usesPageCoordinates: Bool? = nil
    var noteFormat: JournalNoteFormat? = nil
    var shapeKind: JournalShapeKind? = nil
    var layerKey: [UInt8]? = nil

    var isTitleColor: Bool {
        if case .note(_, "journal-title-color", _) = art { return true }
        return false
    }

    var isPhotoLayer: Bool {
        if case .note(_, "photo-layer", _) = art { return true }
        return false
    }

    var photoPropertyStyle: String? {
        if case .note(_, let style, _) = art { return style }
        return nil
    }

    var isPhotoProperty: Bool {
        guard case .note(_, let style, _) = art else { return false }
        return isPhotoLayer || style == "photo-rotation" || style == "photo-scale" || style == "photo-transform"
    }

    static func photoLayer(id: UUID, owner: String) -> JournalMark {
        JournalMark(id: id, photoOwner: owner, author: owner,
                    art: .note(text: "", style: "photo-layer", rect: .zero))
    }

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

struct JournalColor: Codable {
    let red: Double
    let green: Double
    let blue: Double

    init(_ color: Color) {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        UIColor(color).getRed(&red, green: &green, blue: &blue, alpha: nil)
        self.red = red
        self.green = green
        self.blue = blue
    }

    var color: Color { Color(red: red, green: green, blue: blue) }
}

struct JournalNoteFormat: Codable {
    enum Family: String, Codable, CaseIterable {
        case patrickHand = "Patrick Hand"
        case standard = "System"
        case serif = "Serif"
        case rounded = "Rounded"
        case monospaced = "Monospaced"

        var design: Font.Design {
            switch self {
            case .patrickHand, .standard: .default
            case .serif: .serif
            case .rounded: .rounded
            case .monospaced: .monospaced
            }
        }
    }

    var family = Family.standard
    var size = 16
    var bold = false
    var italic = false
    var underline = false
    var ink: JournalColor?
    var fill: JournalColor?

    static func standard(for style: String) -> Self {
        style == "label" ? Self(size: 13, bold: true) : Self()
    }

    var font: Font {
        let base = family == .patrickHand
            ? Font.curio(.body, size: CGFloat(size)).weight(bold ? .bold : .regular)
            : Font.system(size: CGFloat(size), weight: bold ? .bold : .regular, design: family.design)
        return italic ? base.italic() : base
    }

    var inkColor: Color { ink?.color ?? .curioInk }

    func fillColor(for style: String) -> Color {
        if let fill { return fill.color }
        switch style {
        case "tape": return Color(hex: 0xDDA769)
        case "pink": return Color(hex: 0xF4CAD7)
        case "label": return Color(hex: 0xD8E5D0)
        default: return Color(hex: 0xFFF0B4)
        }
    }
}

enum PaintMode: Equatable {
    case browse, ink, sticker, note
    case shape(JournalShapeKind)

    var shapeKind: JournalShapeKind? {
        if case .shape(let kind) = self { return kind }
        return nil
    }
}

enum JournalShapeKind: String, CaseIterable, Codable, Identifiable {
    case square = "Square"
    case rectangle = "Rectangle"
    case circle = "Circle"
    case star = "Star"
    case heart = "Heart"
    case triangle = "Triangle"
    case diamond = "Diamond"

    var id: Self { self }

    var symbol: String {
        switch self {
        case .square: "square.fill"
        case .rectangle: "rectangle.fill"
        case .circle: "circle.fill"
        case .star: "star.fill"
        case .heart: "heart.fill"
        case .triangle: "triangle.fill"
        case .diamond: "diamond.fill"
        }
    }
}

private struct JournalShape: Shape {
    let kind: JournalShapeKind

    func path(in rect: CGRect) -> Path {
        func point(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: rect.minX + rect.width * x, y: rect.minY + rect.height * y)
        }
        switch kind {
        case .square, .rectangle:
            return Path(rect)
        case .circle:
            return Path(ellipseIn: rect)
        case .heart:
            return Path { path in
                path.move(to: point(0.5, 0.98))
                path.addCurve(to: point(0.5, 0.22), control1: point(-0.45, 0.35), control2: point(0.22, -0.25))
                path.addCurve(to: point(0.5, 0.98), control1: point(0.78, -0.25), control2: point(1.45, 0.35))
                path.closeSubpath()
            }
        case .triangle:
            return polygon([point(0.5, 0), point(1, 1), point(0, 1)])
        case .diamond:
            return polygon([point(0.5, 0), point(1, 0.5), point(0.5, 1), point(0, 0.5)])
        case .star:
            let points = (0..<10).map { index in
                let angle = CGFloat(index) * .pi / 5 - .pi / 2
                let radius: CGFloat = index.isMultiple(of: 2) ? 0.5 : 0.22
                return point(0.5 + radius * cos(angle), 0.5 + radius * sin(angle))
            }
            return polygon(points)
        }
    }

    private func polygon(_ points: [CGPoint]) -> Path {
        Path { path in
            path.addLines(points)
            path.closeSubpath()
        }
    }
}

private struct JournalPhotoBounds: PreferenceKey {
    static let defaultValue: [UUID: Anchor<CGRect>] = [:]

    static func reduce(value: inout [UUID: Anchor<CGRect>], nextValue: () -> [UUID: Anchor<CGRect>]) {
        value.merge(nextValue(), uniquingKeysWith: { _, newest in newest })
    }
}

private struct JournalScrollMetrics: Equatable {
    let offset: CGFloat
    let range: CGFloat

    init(_ geometry: ScrollGeometry) {
        let insets = geometry.contentInsets
        offset = geometry.contentOffset.y + insets.top
        let visibleHeight = max(0, geometry.containerSize.height - insets.top - insets.bottom)
        range = max(0, geometry.contentSize.height - visibleHeight)
    }
}

private struct JournalCardEdges: PreferenceKey {
    static let defaultValue: [UUID: CGFloat] = [:]

    static func reduce(value: inout [UUID: CGFloat], nextValue: () -> [UUID: CGFloat]) {
        value.merge(nextValue(), uniquingKeysWith: { _, newest in newest })
    }
}

struct JournalArtView: View {
    let store: CurioStore
    let threadID: String
    @State private var selectedPhotoOwner = ""
    @State private var mode = PaintMode.browse
    @State private var activeInk = UUID()
    @State private var paint = Color.brown
    @State private var stickerID = ""
    @State private var stickerPack: JournalThemeID?
    @State private var noteStyle = "paper"
    @State private var noteDraft = ""
    @State private var noteFormat = JournalNoteFormat()
    @State private var editedNoteID: UUID?
    @State private var viewportHeight: CGFloat = 0
    @State private var paperSize: CGSize = .zero
    @State private var showsNoteComposer = false
    @State private var draftRect: CGRect?
    @State private var selectedMarkID: UUID?
    @State private var photoTransformIDs: [UUID: UUID] = [:]
    @State private var titleSelected = false
    @State private var titleColorDraft = Color.curioInk
    @State private var scrollPosition = ScrollPosition(edge: .top)
    @State private var scrollRange: CGFloat = 0
    @State private var shelfTop: CGFloat?
    @State private var cardEdges: [UUID: CGFloat] = [:]
    @State private var scrollOffset: CGFloat = 0

    var body: some View {
        if let thread = store.thread(id: threadID), store.isMember(of: thread) {
            TimelineView(.periodic(from: .now, by: 1)) { clock in
                let editable = clock.date < thread.expiresAt && (!store.usesCloud || store.cloudOnline)
                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        JournalPageHeader(
                            store: store, thread: thread, now: clock.date,
                            titleColor: titleColorMark(in: thread)?.noteFormat?.ink?.color,
                            titleSelected: titleSelected,
                            onSelectTitle: editable && mode == .browse && thread.creatorID == store.selectedUserID ? {
                                selectedMarkID = nil
                                titleColorDraft = titleColorMark(in: thread)?.noteFormat?.ink?.color ?? JournalPageHeader.ink(for: thread.appearance)
                                titleSelected = true
                            } : nil
                        )
                        photoSpine(thread: thread)
                        if clock.date >= thread.expiresAt {
                            Text("This saved journal is read-only.")
                                .font(.curio(.footnote))
                                .foregroundStyle(Color.curioSecondary)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                    }
                    .padding(.leading, 54)
                    .padding(.trailing, 18)
                    .padding(.top, 18)
                    .padding(.bottom, 36)
                    .frame(minHeight: viewportHeight, alignment: .topLeading)
                    .onGeometryChange(for: CGSize.self) { $0.size } action: { paperSize = $0 }
                    .background {
                        JournalPaperBackground(appearance: thread.appearance)
                    }
                    .overlayPreferenceValue(JournalPhotoBounds.self) { bounds in
                        GeometryReader { geometry in
                            pageArtwork(thread: thread, editable: editable, geometry: geometry, photoBounds: bounds)
                        }
                    }
                    .onPreferenceChange(JournalCardEdges.self) { cardEdges = $0 }
                }
                .scrollPosition($scrollPosition)
                .scrollDisabled(editable)
                .onScrollGeometryChange(for: CGFloat.self) { $0.containerSize.height } action: { _, height in viewportHeight = height }
                .onScrollGeometryChange(for: JournalScrollMetrics.self) { JournalScrollMetrics($0) } action: { _, metrics in
                    scrollRange = metrics.range
                    scrollOffset = metrics.offset
                }
                .overlay(alignment: .leading) {
                    if editable {
                        // Until the final row is laid out, retain the full scroll range.
                        let lastIsMeasured = thread.photos.last.map { cardEdges[$0.id] != nil } ?? false
                        let bottom = lastIsMeasured ? cardEdges.values.max() : nil
                        let end = JournalRailScale.endOffset(
                            cardBottom: bottom, shelfTop: shelfTop, offset: scrollOffset, fullRange: scrollRange
                        )
                        JournalScrollRail(
                            photoCount: thread.photos.count,
                            progress: JournalRailScale.readProgress(offset: scrollOffset, end: end, measured: lastIsMeasured && shelfTop != nil),
                            canScroll: end > 0
                        ) { progress in
                            scrollPosition.scrollTo(y: progress * end)
                        }
                        .padding(.leading, 4)
                        .zIndex(1)
                    }
                }
                .safeAreaInset(edge: .bottom, spacing: 0) {
                    if editable {
                        JournalToolShelf(
                            mode: $mode,
                            paint: $paint,
                            stickerID: $stickerID,
                            noteStyle: $noteStyle,
                            stickerPack: Binding(
                                get: { stickerPack ?? thread.appearance.themeID },
                                set: { stickerPack = $0 }
                            ),
                            selectedMark: selectedMark(in: thread),
                            titleColor: titleSelected ? $titleColorDraft : nil,
                            onSaveTitleColor: {
                                saveTitleColor(to: thread)
                                titleSelected = false
                            },
                            photoSelected: !titleSelected && selectedPhotoOwner == store.selectedUserID && selectedMarkID == nil && mode == .browse,
                            photoLevel: photoLevel(in: thread),
                            onMoveLayer: { forward in
                                let photo = thread.photos.first { $0.userID == store.selectedUserID }
                                if let id = selectedMarkID ?? photo?.id {
                                    store.moveLayer(id: id, threadID: thread.id, forward: forward)
                                }
                            },
                            onSelectPhoto: {
                                selectedPhotoOwner = store.selectedUserID
                                selectedMarkID = nil
                                titleSelected = false
                            },
                            onAddNote: beginNote,
                            onEditNote: editSelectedNote,
                            onDelete: deleteSelectedMark,
                            onRecolor: recolorSelectedMark
                        )
                        .onGeometryChange(for: CGFloat.self) { $0.frame(in: .global).minY } action: { _, top in
                            shelfTop = top
                        }
                    }
                }
                .background {
                    JournalBackSwipeGuard(isEditing: editable)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
                .onChange(of: editable) {
                    if !editable { mode = .browse; selectedMarkID = nil; titleSelected = false; resetTransientState() }
                }
                .sheet(isPresented: $showsNoteComposer) {
                    JournalNoteComposer(text: $noteDraft, format: $noteFormat, style: noteStyle, existing: editedNoteID != nil) {
                        saveNote(to: thread)
                        showsNoteComposer = false
                    }
                }
            }
            .curioNavigationTitle("Journal")
            .toolbarBackground(Color.curioCanvas, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .onChange(of: mode) {
                if mode != .browse { selectedMarkID = nil; titleSelected = false }
                if mode == .note && !["paper", "tape", "label"].contains(noteStyle) { noteStyle = "paper" }
                resetTransientState()
            }
            .onChange(of: thread.participantCount, initial: true) { store.markJournalActivitySeen(thread) }
            .onChange(of: thread.latestActivityAt) { store.markJournalActivitySeen(thread) }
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
    private func photoSpine(thread: CurioThread) -> some View {
        if thread.appearance.layoutID == .twoColumn {
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], alignment: .leading, spacing: 18) {
                ForEach(thread.photos) { photo in
                    photoSlot(photo)
                        .id(photo.id)
                }
            }
        } else {
            LazyVStack(spacing: 22) {
                ForEach(Array(thread.photos.enumerated()), id: \.element.id) { index, photo in
                    HStack {
                        if leadingSpacer(for: index, appearance: thread.appearance) { Spacer(minLength: 42) }
                        photoSlot(photo)
                            .frame(maxWidth: index == 0 ? .infinity : 310)
                        if !leadingSpacer(for: index, appearance: thread.appearance) { Spacer(minLength: index == 0 ? 0 : 42) }
                    }
                    .id(photo.id)
                }
            }
        }
    }

    private func photoSlot(_ photo: CurioPhoto) -> some View {
        Color.clear
            .aspectRatio(1, contentMode: .fit)
            .anchorPreference(key: JournalPhotoBounds.self, value: .bounds) { [photo.id: $0] }
            .allowsHitTesting(false)
    }

    private func photoEditor(_ photo: CurioPhoto, side: CGFloat, editable: Bool) -> some View {
        let canEdit = editable && mode == .browse && photo.userID == store.selectedUserID
        return JournalPhotoEditor(
            photo: photo,
            contributor: store.name(for: photo.userID),
            side: side,
            transform: photoTransform(for: photo),
            isSelected: canEdit && !titleSelected && selectedPhotoOwner == photo.userID && selectedMarkID == nil,
            canEdit: canEdit,
            onSelect: {
                selectedPhotoOwner = photo.userID
                selectedMarkID = nil
                titleSelected = false
            },
            onTransform: { savePhotoTransform(photo, transform: $0) }
        )
    }

    private func pageArtwork(
        thread: CurioThread, editable: Bool, geometry: GeometryProxy, photoBounds: [UUID: Anchor<CGRect>]
    ) -> some View {
        let inkID = activeInk
        let size = geometry.size
        let photosByOwner = Dictionary(uniqueKeysWithValues: thread.photos.map { ($0.userID, $0) })
        return ZStack(alignment: .topLeading) {
            ForEach(store.journalLayers(for: thread)) { mark in
                if mark.isPhotoLayer {
                    if let photo = photosByOwner[mark.photoOwner], let anchor = photoBounds[photo.id] {
                        let frame = geometry[anchor]
                        photoEditor(photo, side: frame.width, editable: editable)
                            .position(x: frame.midX, y: frame.midY)
                    }
                } else if mark.usesPageCoordinates == true {
                    if !(editable && mode == .ink && mark.id == inkID) {
                        markView(mark, width: size.width, pageHeight: size.height, editable: editable)
                    }
                } else if let photo = photosByOwner[mark.photoOwner], let anchor = photoBounds[photo.id] {
                    let frame = geometry[anchor]
                    markView(mark, width: frame.width, editable: editable)
                        .clipped()
                        .position(x: frame.midX, y: frame.midY)
                }
            }

            if editable, size.width > 0, let firstPhoto = thread.photos.first {
                switch mode {
                case .ink:
                    JournalInkCanvas { data, width in
                        savePageMark(.ink(data: data, canvasWidth: width), id: inkID, thread: thread, anchor: firstPhoto)
                    }
                    .frame(width: size.width, height: size.height)
                    .id(inkID)
                case .shape, .sticker:
                    if let draftRect {
                        JournalMarkArtwork(art: draftArtwork(rect: draftRect, theme: thread.appearance.themeID),
                                           side: size.width, shapeKind: mode.shapeKind)
                            .allowsHitTesting(false)
                    }
                    Color.clear
                        .frame(width: size.width, height: size.height)
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 1)
                                .onChanged { draftRect = dragRect($0, size: size) }
                                .onEnded { value in
                                    let rect = dragRect(value, size: size)
                                    draftRect = nil
                                    guard rect.width > 0.02, rect.height > 0.02 else { return }
                                    savePageMark(draftArtwork(rect: rect, theme: thread.appearance.themeID),
                                                 id: UUID(), thread: thread, anchor: firstPhoto, shapeKind: mode.shapeKind)
                                }
                        )
                case .browse, .note:
                    EmptyView()
                }
            }
        }
        .frame(width: size.width, height: size.height)
    }

    private func markView(_ mark: JournalMark, width: CGFloat, pageHeight: CGFloat? = nil, editable: Bool) -> some View {
        JournalMarkView(
            mark: mark,
            side: width,
            isOwner: editable && mode == .browse && mark.author == store.selectedUserID,
            isSelected: selectedMarkID == mark.id,
            onSelect: {
                selectedPhotoOwner = mark.photoOwner
                selectedMarkID = mark.id
                titleSelected = false
            },
            onUpdate: { store.saveMark($0, threadID: threadID) },
            pageHeight: pageHeight
        )
    }

    private func savePageMark(
        _ art: JournalMark.Art, id: UUID, thread: CurioThread, anchor: CurioPhoto, shapeKind: JournalShapeKind? = nil
    ) {
        store.saveMark(
            JournalMark(id: id, photoOwner: anchor.userID, author: store.selectedUserID, art: art,
                        usesPageCoordinates: true, shapeKind: shapeKind),
            threadID: thread.id
        )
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

    private func dragRect(_ value: DragGesture.Value, size: CGSize) -> CGRect {
        // Both axes use page width so appending to the journal does not stretch earlier marks.
        let width = max(1, size.width)
        func unit(_ point: CGFloat, limit: CGFloat) -> CGFloat { min(limit, max(0, point)) / width }
        let x = unit(value.startLocation.x, limit: size.width)
        let y = unit(value.startLocation.y, limit: size.height)
        var dx = unit(value.location.x, limit: size.width) - x
        var dy = unit(value.location.y, limit: size.height) - y
        if mode.shapeKind == .square || mode.shapeKind == .circle {
            let length = min(abs(dx), abs(dy))
            dx = dx < 0 ? -length : length
            dy = dy < 0 ? -length : length
        }
        return CGRect(x: min(x, x + dx), y: min(y, y + dy), width: abs(dx), height: abs(dy))
    }

    private func draftArtwork(rect: CGRect, theme: JournalThemeID) -> JournalMark.Art {
        if mode == .sticker {
            let choices = (stickerPack ?? theme).stickerChoices
            let choice = choices.first { $0.id == stickerID } ?? choices[0]
            let image = JournalStickerImage(name: choice.id, assetName: choice.assetName)
            return .sticker(name: choice.id, assetName: choice.assetName, rect: image.fittedRect(in: rect))
        }
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        UIColor(paint).getRed(&red, green: &green, blue: &blue, alpha: nil)
        return .block(rect: rect, red: red, green: green, blue: blue)
    }

    private func beginNote() {
        editedNoteID = nil
        noteDraft = ""
        noteFormat = .standard(for: noteStyle)
        noteFormat.family = .patrickHand
        showsNoteComposer = true
    }

    private func editSelectedNote() {
        guard let selectedMarkID,
              let mark = store.journalMarks[threadID, default: []].first(where: { $0.id == selectedMarkID }),
              case let .note(text, style, _) = mark.art else { return }
        editedNoteID = mark.id
        noteDraft = text
        noteStyle = style
        noteFormat = mark.noteFormat ?? .standard(for: style)
        showsNoteComposer = true
    }

    private func saveNote(to thread: CurioThread) {
        if let editedNoteID {
            guard var mark = store.journalMarks[threadID, default: []].first(where: { $0.id == editedNoteID }) else { return }
            mark.noteFormat = noteFormat
            store.saveMark(mark, threadID: thread.id)
            return
        }

        let text = noteDraft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, let firstPhoto = thread.photos.first, paperSize.width > 0 else { return }
        let height: CGFloat = noteStyle == "tape" ? 0.17 : 0.25
        let visibleCenter = (max(0, scrollOffset) + viewportHeight / 2) / paperSize.width
        let maxY = max(0, paperSize.height / paperSize.width - height)
        let rect = CGRect(x: 0.18, y: min(maxY, max(0, visibleCenter - height / 2)), width: 0.64, height: height)
        let mark = JournalMark(
            id: UUID(),
            photoOwner: firstPhoto.userID,
            author: store.selectedUserID,
            art: .note(text: text, style: noteStyle, rect: rect),
            usesPageCoordinates: true,
            noteFormat: noteFormat
        )
        store.saveMark(mark, threadID: thread.id)
        mode = .browse
        if store.journalMarks[thread.id, default: []].contains(where: { $0.id == mark.id }) {
            selectedMarkID = mark.id
        }
    }

    private func photoProperties(for photo: CurioPhoto) -> [JournalMark] {
        store.journalMarks[threadID, default: []].filter {
            $0.photoOwner == photo.userID && $0.author == photo.userID && $0.isPhotoProperty
        }
    }

    private func photoTransform(for photo: CurioPhoto) -> JournalPhotoTransform {
        let properties = photoProperties(for: photo)
        if let mark = properties.last(where: { $0.photoPropertyStyle == "photo-transform" }) {
            return JournalPhotoTransform(
                scale: JournalPhotoTransform.clamped(mark.effectiveScale),
                rotation: mark.effectiveRotation,
                offset: .zero
            )
        }
        func legacyValue(_ key: String) -> Double? {
            guard let mark = properties.last(where: { $0.photoPropertyStyle == key }),
                  case .note(let value, _, _) = mark.art else { return nil }
            return Double(value)
        }
        return JournalPhotoTransform(
            scale: JournalPhotoTransform.clamped(CGFloat(legacyValue("photo-scale") ?? 1)),
            rotation: .degrees(legacyValue("photo-rotation") ?? 0),
            offset: .zero
        )
    }

    private func savePhotoTransform(_ photo: CurioPhoto, transform: JournalPhotoTransform) {
        guard photo.userID == store.selectedUserID else { return }
        let existing = photoProperties(for: photo).last { $0.photoPropertyStyle == "photo-transform" }
        let id = existing?.id ?? photoTransformIDs[photo.id] ?? UUID()
        photoTransformIDs[photo.id] = id
        var mark = existing ?? JournalMark(id: id, photoOwner: photo.userID, author: photo.userID,
                                           art: .note(text: "", style: "photo-transform", rect: .zero))
        mark.scale = transform.scale
        mark.rotationDegrees = transform.rotation.degrees
        mark.offsetX = nil
        mark.offsetY = nil
        store.saveMark(mark, threadID: threadID)
    }

    private func titleColorMark(in thread: CurioThread) -> JournalMark? {
        store.journalMarks[thread.id, default: []].last {
            $0.isTitleColor && $0.author == thread.creatorID && $0.photoOwner == thread.creatorID
        }
    }

    private func saveTitleColor(to thread: CurioThread) {
        guard thread.creatorID == store.selectedUserID, !thread.isExpired else { return }
        var mark = titleColorMark(in: thread) ?? JournalMark(
            id: UUID(), photoOwner: thread.creatorID, author: thread.creatorID,
            art: .note(text: "", style: "journal-title-color", rect: .zero)
        )
        var format = JournalNoteFormat()
        format.ink = JournalColor(titleColorDraft)
        mark.noteFormat = format
        store.saveMark(mark, threadID: thread.id)
    }

    private func resetTransientState() {
        activeInk = UUID()
        draftRect = nil
    }

    private func photoLevel(in thread: CurioThread) -> (number: Int, count: Int)? {
        guard selectedPhotoOwner == store.selectedUserID, selectedMarkID == nil else { return nil }
        let layers = store.journalLayers(for: thread)
        guard let index = layers.firstIndex(where: { $0.isPhotoLayer && $0.author == store.selectedUserID }) else { return nil }
        return (index + 1, layers.count)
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

    private func recolorSelectedMark(_ color: Color) {
        guard let selectedMarkID,
              var mark = store.journalMarks[threadID, default: []].first(where: { $0.id == selectedMarkID }),
              case let .block(rect, _, _, _) = mark.art else { return }
        let fill = JournalColor(color)
        mark.art = .block(rect: rect, red: fill.red, green: fill.green, blue: fill.blue)
        store.saveMark(mark, threadID: threadID)
    }
}

private struct JournalBackSwipeGuard: UIViewControllerRepresentable {
    let isEditing: Bool

    func makeUIViewController(context: Context) -> Controller {
        Controller()
    }

    func updateUIViewController(_ controller: Controller, context: Context) {
        controller.blocksBackSwipes = isEditing
    }

    static func dismantleUIViewController(_ controller: Controller, coordinator: ()) {
        controller.restoreBackSwipes()
    }

    final class Controller: UIViewController {
        var blocksBackSwipes = false {
            didSet { updateBackSwipes() }
        }

        private var isVisible = false
        private var disabledRecognizers: [UIGestureRecognizer] = []

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            isVisible = true
            updateBackSwipes()
        }

        override func viewWillDisappear(_ animated: Bool) {
            super.viewWillDisappear(animated)
            isVisible = false
            restoreBackSwipes()
        }

        private func updateBackSwipes() {
            guard isVisible, blocksBackSwipes, let navigationController else {
                restoreBackSwipes()
                return
            }

            let recognizers = [
                navigationController.interactivePopGestureRecognizer,
                navigationController.interactiveContentPopGestureRecognizer
            ].compactMap { $0 }
            for recognizer in recognizers where recognizer.isEnabled {
                if !disabledRecognizers.contains(where: { $0 === recognizer }) {
                    disabledRecognizers.append(recognizer)
                }
                recognizer.isEnabled = false
            }
        }

        func restoreBackSwipes() {
            for recognizer in disabledRecognizers {
                recognizer.isEnabled = true
            }
            disabledRecognizers.removeAll()
        }
    }
}

struct JournalRailScale {
    static let capacity = 9
    let unlocked: Int
    let travel: CGFloat

    init(photoCount: Int, height: CGFloat) {
        unlocked = min(Self.capacity, max(0, photoCount))
        travel = max(0, height - 34) * CGFloat(unlocked) / CGFloat(Self.capacity)
    }

    // Both edges are in screen coordinates. The remaining distance excludes
    // toolbar and navigation insets, even when the tool shelf expands.
    static func endOffset(cardBottom: CGFloat?, shelfTop: CGFloat?, offset: CGFloat, fullRange: CGFloat) -> CGFloat {
        guard let cardBottom, let shelfTop else { return fullRange }
        return min(fullRange, max(0, offset + (cardBottom - shelfTop)))
    }

    static func readProgress(offset: CGFloat, end: CGFloat, measured: Bool) -> CGFloat {
        guard end > 0 else { return measured ? 1 : 0 }
        return min(1, max(0, offset / end))
    }

    func progress(at y: CGFloat) -> CGFloat {
        travel > 0 ? min(1, max(0, (y - 17) / travel)) : 0
    }
}

struct JournalScrollRail: View {
    let photoCount: Int
    let progress: CGFloat
    let canScroll: Bool
    let onScroll: (CGFloat) -> Void
    @Namespace private var railCoordinates
    private enum Grab {
        case locked
        case active(CGFloat)
    }
    @GestureState private var grab: Grab?

    private func startGrab(at y: CGFloat, thumbY: CGFloat, travel: CGFloat) -> Grab {
        let delta = y - thumbY - 17
        if abs(delta) <= 17 { return .active(delta) }
        return y <= travel + 17 ? .active(0) : .locked
    }

    private var clampedProgress: CGFloat { min(1, max(0, progress)) }

    var body: some View {
        GeometryReader { geometry in
            let height = max(34, geometry.size.height - geometry.safeAreaInsets.bottom - 16)
            let scale = JournalRailScale(photoCount: photoCount, height: height)
            let thumbY = clampedProgress * scale.travel
            ZStack(alignment: .top) {
                VStack(spacing: 0) {
                    ForEach(0..<JournalRailScale.capacity, id: \.self) { index in
                        Capsule()
                            .fill(index < scale.unlocked ? Color.curioPencilBrown : Color(hex: 0xD1D1D1))
                            .padding(.vertical, 2)
                    }
                }
                .frame(width: 8, height: height - 34)
                .padding(.vertical, 17)

                Circle()
                    .fill(Color.curioAction)
                    .overlay {
                        Image(systemName: "arrow.up.and.down")
                            .font(.curio(.caption).bold())
                            .foregroundStyle(.white)
                    }
                    .overlay { Circle().strokeBorder(.white, lineWidth: 1) }
                    .frame(width: 34, height: 34)
                    .offset(y: thumbY)
            }
            .frame(width: 44, height: height, alignment: .top)
            .contentShape(Rectangle())
            .coordinateSpace(name: railCoordinates)
            .gesture(
                DragGesture(minimumDistance: 0, coordinateSpace: .named(railCoordinates))
                    .updating($grab) { value, state, _ in
                        if state == nil {
                            state = startGrab(at: value.startLocation.y, thumbY: thumbY, travel: scale.travel)
                        }
                    }
                    .onChanged { value in
                        let origin = grab ?? startGrab(at: value.startLocation.y, thumbY: thumbY, travel: scale.travel)
                        guard case let .active(grab) = origin else { return }
                        onScroll(scale.progress(at: value.location.y - grab))
                    }
            )
            .padding(.top, 8)
        }
        .frame(width: 44)
        .disabled(!canScroll || photoCount == 0)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Journal page scroll")
        .accessibilityValue("\(min(photoCount, JournalRailScale.capacity)) of 9 unlocked, \(Double(clampedProgress).formatted(.percent.precision(.fractionLength(0))))")
        .accessibilityAdjustableAction { direction in
            guard canScroll, photoCount > 0 else { return }
            switch direction {
            case .increment: onScroll(min(1, clampedProgress + 0.15))
            case .decrement: onScroll(max(0, clampedProgress - 0.15))
            @unknown default: break
            }
        }
    }
}

struct JournalPageHeader: View {
    let store: CurioStore
    let thread: CurioThread
    let now: Date
    let titleColor: Color?
    let titleSelected: Bool
    let onSelectTitle: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Group {
                if let onSelectTitle {
                    Button(action: onSelectTitle) { title }
                        .buttonStyle(.plain)
                        .accessibilityHint("Select to change the title color")
                        .accessibilityAddTraits(titleSelected ? .isSelected : [])
                } else {
                    title
                }
            }
            .accessibilityAddTraits(.isHeader)
            let started = thread.openedAt.formatted(date: .abbreviated, time: .omitted)
            let author = store.name(for: thread.creatorID)
            let status = thread.minutesLeft(at: now).map { Text("\($0) min left") } ?? Text("Ended")
            // Reserve the two-digit countdown height so the photo anchors stay put at expiry.
            ZStack(alignment: .topLeading) {
                Text("Started by \(author) · \(started) · 00 min left")
                    .hidden().accessibilityHidden(true)
                Text("Started by \(author) · \(started) · \(status)")
            }
            .fixedSize(horizontal: false, vertical: true)
            .font(.curio(.subheadline))
            .foregroundStyle(paperInk)
        }
        .padding(needsPaperStrip ? 8 : 0)
        .background(needsPaperStrip ? Color.curioCanvas : .clear, in: RoundedRectangle(cornerRadius: 5))
    }

    private var paper: Color { Color(journalHex: thread.appearance.baseColorHex) }
    private var needsPaperStrip: Bool { thread.appearance.patternID != .none }
    private var paperInk: Color { needsPaperStrip ? .curioInk : Self.ink(for: thread.appearance) }

    static func ink(for appearance: JournalAppearanceSnapshot) -> Color {
        if appearance.patternID != .none { return .curioInk }
        return luminance(Color(journalHex: appearance.baseColorHex)) > 0.179 ? .black : .white
    }

    private static func luminance(_ color: Color) -> Double {
        let rgb = JournalColor(color)
        func linear(_ channel: Double) -> Double {
            channel <= 0.04045 ? channel / 12.92 : pow((channel + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(rgb.red) + 0.7152 * linear(rgb.green) + 0.0722 * linear(rgb.blue)
    }

    private var titleBacking: Color? {
        guard let titleColor else { return nil }
        let ink = Self.luminance(titleColor)
        let surface = Self.luminance(needsPaperStrip ? .curioCanvas : paper)
        guard (max(ink, surface) + 0.05) / (min(ink, surface) + 0.05) < 4.5 else { return nil }
        return ink > 0.179 ? .black : .white
    }

    private var title: some View {
        Text(thread.prompt)
            .font(.curio(.largeTitle).bold())
            .foregroundStyle(titleColor ?? paperInk)
            .background {
                if let titleBacking {
                    RoundedRectangle(cornerRadius: 4).fill(titleBacking).padding(-3)
                }
            }
            .overlay {
                if titleSelected {
                    RoundedRectangle(cornerRadius: 4)
                        .strokeBorder(Color.curioPencilBrown, style: StrokeStyle(lineWidth: 1, dash: [4, 3]))
                        .padding(-4)
                        .allowsHitTesting(false)
                }
            }
    }
}

struct JournalToolShelf: View {
    @Binding var mode: PaintMode
    @Binding var paint: Color
    @Binding var stickerID: String
    @Binding var noteStyle: String
    @Binding var stickerPack: JournalThemeID
    let selectedMark: JournalMark?
    let titleColor: Binding<Color>?
    let onSaveTitleColor: () -> Void
    let photoSelected: Bool
    let photoLevel: (number: Int, count: Int)?
    let onMoveLayer: (Bool) -> Void
    let onSelectPhoto: () -> Void
    let onAddNote: () -> Void
    let onEditNote: () -> Void
    let onDelete: () -> Void
    let onRecolor: (Color) -> Void

    @ViewBuilder private var layerButtons: some View {
        Button("Back", systemImage: "square.2.layers.3d.bottom.filled") { onMoveLayer(false) }
            .accessibilityLabel("Move back one layer")
        Button("Forward", systemImage: "square.2.layers.3d.top.filled") { onMoveLayer(true) }
            .accessibilityLabel("Move forward one layer")
    }

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 12) {
                Button { mode = .browse } label: {
                    toolLabel("Select", icon: .select, active: mode == .browse)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(mode == .browse ? .isSelected : [])

                Menu {
                    Button { mode = .note } label: { Label("Text box", systemImage: "character.textbox") }
                    Menu("Shape") {
                        ForEach(JournalShapeKind.allCases) { kind in
                            Button { mode = .shape(kind) } label: {
                                Label(kind.rawValue, systemImage: kind.symbol)
                            }
                        }
                    }
                    Button { mode = .sticker } label: { Label("Sticker", systemImage: "sparkles") }
                } label: {
                    toolLabel("Insert", icon: .insert, active: isInsertActive)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(isInsertActive ? .isSelected : [])

                Button { mode = .ink } label: {
                    toolLabel("Draw", icon: .draw, active: mode == .ink)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(mode == .ink ? .isSelected : [])

                Spacer(minLength: 0)
                if mode == .browse && !photoSelected {
                    Button(action: onSelectPhoto) {
                        Label("Select my photo", systemImage: "photo")
                            .labelStyle(.iconOnly)
                            .frame(minWidth: 44, minHeight: 44)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)

            if let titleColor {
                HStack {
                    ColorPicker("Title color", selection: titleColor, supportsOpacity: false)
                    Button("Done", action: onSaveTitleColor)
                }
                .padding(.horizontal)
            }

            if let selectedMark {
                HStack(spacing: 12) {
                    switch selectedMark.art {
                    case let .block(_, red, green, blue):
                        ColorPicker("Shape fill", selection: Binding(
                            get: { Color(red: red, green: green, blue: blue) },
                            set: onRecolor
                        ), supportsOpacity: false)
                        .labelsHidden()
                    case .note:
                        Button("Format", systemImage: "textformat", action: onEditNote)
                    default:
                        EmptyView()
                    }
                    layerButtons
                    Spacer()
                    Button("Delete", systemImage: "trash", role: .destructive, action: onDelete)
                }
                .font(.curio(.caption))
                .padding(.horizontal)
                .accessibilityElement(children: .contain)
                Text("Drag to move · drag a blue corner to resize · drag the top circle to rotate")
                    .font(.curio(.caption2))
                    .foregroundStyle(Color.curioSecondary)
            }

            if photoSelected {
                HStack(spacing: 16) {
                    layerButtons
                    Spacer()
                    if let photoLevel {
                        Text("\(photoLevel.number) / \(photoLevel.count)")
                            .accessibilityLabel("Layer \(photoLevel.number) of \(photoLevel.count)")
                    }
                }
                .font(.curio(.caption))
                .padding(.horizontal)
            }

            if mode.shapeKind != nil {
                ColorPicker("Fill color", selection: $paint, supportsOpacity: false)
                    .padding(.horizontal)
            } else if mode == .sticker {
                let choices = stickerPack.stickerChoices
                let activeID = choices.first { $0.id == stickerID }?.id ?? choices.first?.id
                Picker("Sticker pack", selection: $stickerPack) {
                    ForEach(JournalThemeID.allCases) { theme in
                        Text(theme.title).tag(theme)
                    }
                }
                .pickerStyle(.menu)
                .padding(.horizontal)
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 10) {
                        ForEach(choices) { choice in
                            Button { stickerID = choice.id } label: {
                                JournalStickerImage(name: choice.id, assetName: choice.assetName)
                                    .frame(width: 44, height: 44)
                                    .padding(4)
                                    .background(activeID == choice.id ? Color.curioSent : Color.clear, in: RoundedRectangle(cornerRadius: 8))
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(choice.label)
                            .accessibilityAddTraits(activeID == choice.id ? .isSelected : [])
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 52)
                .id(stickerPack)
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
        .background { Color.curioCanvas.ignoresSafeArea(edges: .bottom) }
    }

    private var isInsertActive: Bool {
        mode == .note || mode.shapeKind != nil || mode == .sticker
    }

    private func toolLabel(_ title: String, icon: CurioPencilIcon, active: Bool) -> some View {
        VStack(spacing: 2) {
            HStack(spacing: 5) {
                icon.image(size: 25)
                Text(title)
                    .font(.curio(.subheadline).weight(.semibold))
                    .foregroundStyle(Color.curioInk)
            }
            CurioPencilUnderline(active: active)
        }
        .padding(.horizontal, 8)
        .frame(minHeight: 44)
        .contentShape(Rectangle())
    }

}

struct JournalPhotoTransform {
    var scale: CGFloat
    var rotation: Angle
    // Position relative to the artboard width so it survives layout changes.
    var offset: CGSize

    static func clamped(_ scale: CGFloat) -> CGFloat {
        min(1.6, max(0.4, scale))
    }

    func centeredResize(corner: CGPoint, travel: CGSize) -> Self {
        let angle = rotation.radians
        let x = corner.x * cos(angle) - corner.y * sin(angle)
        let y = corner.x * sin(angle) + corner.y * cos(angle)
        let radius = hypot(x, y)
        guard radius > 0 else { return self }
        let target = CGPoint(x: x * scale + travel.width, y: y * scale + travel.height)
        let nextScale = hypot(target.x, target.y) / radius
        return Self(scale: Self.clamped(nextScale), rotation: rotation, offset: .zero)
    }

    func resized(grabbed: CGPoint, opposite: CGPoint, travel: CGSize, side: CGFloat,
                 limits: ClosedRange<CGFloat> = 0.4...1.6) -> Self {
        let angle = rotation.radians
        func rotate(_ point: CGPoint) -> CGPoint {
            CGPoint(x: point.x * cos(angle) - point.y * sin(angle),
                    y: point.x * sin(angle) + point.y * cos(angle))
        }
        let diagonal = rotate(CGPoint(x: grabbed.x - opposite.x, y: grabbed.y - opposite.y))
        let lengthSquared = diagonal.x * diagonal.x + diagonal.y * diagonal.y
        guard side > 0, lengthSquared > 0 else { return self }
        let delta = (travel.width * diagonal.x + travel.height * diagonal.y) / lengthSquared
        let nextScale = min(limits.upperBound, max(limits.lowerBound, scale + delta))
        let anchor = rotate(opposite)
        // Compensate for scaling around the image center so the opposite corner stays put.
        let compensation = (scale - nextScale) / side
        return Self(scale: nextScale, rotation: rotation,
                    offset: CGSize(width: offset.width + anchor.x * compensation,
                                   height: offset.height + anchor.y * compensation))
    }
}

struct JournalPhotoEditor: View {
    let photo: CurioPhoto
    let contributor: String
    let side: CGFloat
    let transform: JournalPhotoTransform
    let isSelected: Bool
    let canEdit: Bool
    let onSelect: () -> Void
    let onTransform: (JournalPhotoTransform) -> Void
    @GestureState private var liveResize: JournalPhotoTransform?
    @GestureState private var liveRotation = Angle.zero

    @Namespace private var photoCoordinates

    private var basePhotoSide: CGFloat { side * 0.84 }
    private var border: CGFloat { basePhotoSide * 0.014 }
    private var captionHeight: CGFloat { basePhotoSide * 0.082 }

    var body: some View {
        let placement = liveResize ?? transform
        let displayedRotation = placement.rotation + liveRotation

        ZStack {
            photoCard(scale: placement.scale)
                .rotationEffect(displayedRotation)
                .allowsHitTesting(canEdit)
                .onTapGesture(perform: onSelect)

            if isSelected {
                selectionControls(scale: placement.scale)
                    .frame(width: side, height: side)
                    .rotationEffect(displayedRotation)
            }
        }
        .frame(width: side, height: side)
        .coordinateSpace(name: photoCoordinates)
    }

    private func photoCard(scale: CGFloat) -> some View {
        let photoSide = basePhotoSide * scale
        let edge = border * scale
        let strip = captionHeight * scale

        return PhotoTile(photo: photo, name: "")
            .frame(width: photoSide, height: photoSide)
            .background {
                Rectangle()
                    .fill(.white)
                    .frame(width: photoSide + 2 * edge, height: photoSide + 2 * edge + strip)
                    .background {
                        GeometryReader { card in
                            Color.clear.preference(
                                key: JournalCardEdges.self,
                                value: [photo.id: card.frame(in: .global).maxY]
                            )
                        }
                    }
                    .offset(y: strip / 2)
            }
            .overlay(alignment: .bottom) {
                Text(contributor)
                    .font(.curio(.caption, size: min(13, max(8, strip * 0.55))).weight(.medium))
                    .foregroundStyle(Color(white: 0.3))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .padding(.horizontal, edge)
                    .frame(width: photoSide, height: strip)
                    .offset(y: strip)
                    .allowsHitTesting(false)
            }
            .accessibilityLabel("Photo by \(contributor)")
    }

    private func selectionControls(scale: CGFloat) -> some View {
        let center = side / 2
        let halfWidth = (basePhotoSide / 2 + border) * scale
        let top = center - halfWidth
        let bottom = center + halfWidth
        let left = center - halfWidth
        let right = center + halfWidth

        return ZStack {
            Rectangle()
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: right - left, height: bottom - top)
                .position(x: center, y: (top + bottom) / 2)
                .allowsHitTesting(false)

            Path { path in
                path.move(to: CGPoint(x: center, y: top))
                path.addLine(to: CGPoint(x: center, y: top - 24))
            }
            .stroke(Color.blue, lineWidth: 2)
            .allowsHitTesting(false)

            ForEach(0..<4) { corner in
                let point = cornerPoint(corner)
                handle
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
                    .highPriorityGesture(resizeGesture(corner: corner))
                    .position(x: center + point.x * scale, y: center + point.y * scale)
            }

            Circle()
                .fill(.white)
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: 18, height: 18)
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
                .highPriorityGesture(rotationGesture)
                .position(x: center, y: top - 32)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Selected photo")
        .accessibilityHint("Drag any corner to resize around the fixed photo center, or use the top handle to rotate.")
    }

    private var handle: some View {
        Rectangle()
            .fill(.white)
            .stroke(Color.blue, lineWidth: 2)
            .frame(width: 16, height: 16)
    }

    private func cornerPoint(_ corner: Int) -> CGPoint {
        let edge = basePhotoSide / 2 + border
        return CGPoint(x: corner.isMultiple(of: 2) ? -edge : edge,
                       y: corner < 2 ? -edge : edge)
    }

    private func resizeGesture(corner: Int) -> some Gesture {
        let grabbed = cornerPoint(corner)
        return DragGesture(minimumDistance: 0, coordinateSpace: .named(photoCoordinates))
            .updating($liveResize) { value, state, _ in
                state = transform.centeredResize(corner: grabbed, travel: value.translation)
            }
            .onEnded { value in
                guard value.translation != .zero else { return }
                onTransform(transform.centeredResize(corner: grabbed, travel: value.translation))
            }
    }

    private var rotationGesture: some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .named(photoCoordinates))
            .updating($liveRotation) { value, state, _ in
                state = angle(from: value.startLocation, to: value.location)
            }
            .onEnded { value in
                var next = transform
                next.rotation += angle(from: value.startLocation, to: value.location)
                onTransform(next)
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

private struct JournalMarkRotationPivot {
    let center: CGPoint
    let scaleAnchor: CGPoint

    func scaledCenter(at scale: CGFloat) -> CGPoint {
        CGPoint(x: scaleAnchor.x + (center.x - scaleAnchor.x) * scale,
                y: scaleAnchor.y + (center.y - scaleAnchor.y) * scale)
    }

    // Existing offsets were saved with rotation around the unscaled center.
    func savedOffsetCorrection(at scale: CGFloat, angle: Angle) -> CGSize {
        let scaled = scaledCenter(at: scale)
        let x = scaled.x - center.x
        let y = scaled.y - center.y
        return CGSize(width: x * cos(angle.radians) - y * sin(angle.radians) - x,
                      height: x * sin(angle.radians) + y * cos(angle.radians) - y)
    }
}

struct JournalMarkView: View {
    let mark: JournalMark
    let side: CGFloat
    let isOwner: Bool
    let isSelected: Bool
    let onSelect: () -> Void
    let onUpdate: (JournalMark) -> Void
    let pageHeight: CGFloat?

    @GestureState private var drag = CGSize.zero
    @GestureState private var magnification: CGFloat = 1
    @GestureState private var rotation = Angle.zero
    @GestureState private var handleResize: JournalPhotoTransform?
    @GestureState private var handleRotation = Angle.zero

    @Namespace private var markCoordinates

    var body: some View {
        let rect = selectionRect
        let scale = displayedScale
        let pivot = rotationPivot
        let center = pivot.scaledCenter(at: scale)
        let offset = handleResize?.offset ?? mark.effectiveOffset
        let correction = pivot.savedOffsetCorrection(at: scale, angle: mark.effectiveRotation)
        let height = pageHeight ?? side
        let verticalAnchorScale = side / max(1, height)
        ZStack {
            JournalMarkArtwork(art: mark.art, side: side, usesPageCoordinates: mark.usesPageCoordinates == true,
                               noteFormat: mark.noteFormat, shapeKind: mark.shapeKind)
                .allowsHitTesting(false)
            Color.clear
                .frame(width: max(44, rect.width * side), height: max(44, rect.height * side))
                .contentShape(Rectangle())
                .position(x: rect.midX * side, y: rect.midY * side)
            if isSelected {
                selectionControls
            }
        }
            .frame(width: side, height: height)
            .scaleEffect(
                scale,
                anchor: UnitPoint(x: pivot.scaleAnchor.x, y: pivot.scaleAnchor.y * verticalAnchorScale)
            )
            .rotationEffect(
                mark.effectiveRotation + rotation + handleRotation,
                anchor: UnitPoint(x: center.x, y: center.y * verticalAnchorScale)
            )
            .offset(
                x: (offset.width + drag.width + correction.width) * side,
                y: (offset.height + drag.height + correction.height) * side
            )
            .allowsHitTesting(isOwner)
            .onTapGesture(perform: onSelect)
            .gesture(transformGesture)
            .frame(width: side, height: height)
            .coordinateSpace(name: markCoordinates)
    }

    private var displayedScale: CGFloat {
        handleResize?.scale ?? min(4, max(0.25, mark.effectiveScale * magnification))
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
                .stroke(Color.blue, lineWidth: 2 / displayedScale)
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: centerX, y: rect.midY * side)

            Path { path in
                path.move(to: CGPoint(x: centerX, y: top))
                path.addLine(to: CGPoint(x: centerX, y: top - 24 / displayedScale))
            }
            .stroke(Color.blue, lineWidth: 2 / displayedScale)

            ForEach(0..<4) { corner in
                selectionHandle
                    .frame(width: 44 / displayedScale, height: 44 / displayedScale)
                    .contentShape(Rectangle())
                    .highPriorityGesture(resizeHandleGesture(corner: corner))
                    .position(x: corner.isMultiple(of: 2) ? left : right, y: corner < 2 ? top : bottom)
            }

            Circle()
                .fill(.white)
                .stroke(Color.blue, lineWidth: 2)
                .frame(width: 18, height: 18)
                .scaleEffect(1 / displayedScale)
                .frame(width: 44 / displayedScale, height: 44 / displayedScale)
                .contentShape(Rectangle())
                .highPriorityGesture(rotationHandleGesture)
                .position(x: centerX, y: top - 32 / displayedScale)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Selected journal object")
        .accessibilityHint("Drag the object to move it. Drag any corner handle to resize, or the top handle to rotate.")
    }

    private var selectionHandle: some View {
        Rectangle()
            .fill(.white)
            .stroke(Color.blue, lineWidth: 2)
            .frame(width: 16, height: 16)
            .scaleEffect(1 / displayedScale)
    }

    private var originalStickerRect: CGRect? {
        switch mark.art {
        case .botanical(_, let rect), .sticker(_, _, let rect): rect
        default: nil
        }
    }

    private var rotationPivot: JournalMarkRotationPivot {
        let rect = selectionRect
        return JournalMarkRotationPivot(center: CGPoint(x: rect.midX, y: rect.midY),
                                        scaleAnchor: (originalStickerRect ?? rect).origin)
    }

    private var selectionRect: CGRect {
        switch mark.art {
        case .block(let rect, _, _, _), .note(_, _, let rect):
            return rect
        case .botanical(let name, let rect):
            return JournalStickerImage(name: name, assetName: "plant-\(name)").fittedRect(in: rect)
        case .sticker(let name, let asset, let rect):
            return JournalStickerImage(name: name, assetName: asset).fittedRect(in: rect)
        case let .ink(data, canvasWidth):
            if canvasWidth > 0, let drawing = try? PKDrawing(data: data), !drawing.bounds.isEmpty {
                let padded = drawing.bounds.insetBy(dx: -6, dy: -6)
                let square = CGRect(x: 0, y: 0, width: canvasWidth, height: canvasWidth)
                let bounds = mark.usesPageCoordinates == true ? padded : padded.intersection(square)
                if !bounds.isEmpty {
                    return bounds.applying(CGAffineTransform(scaleX: 1 / canvasWidth, y: 1 / canvasWidth))
                }
            }
            return CGRect(x: 0.05, y: 0.05, width: 0.9, height: 0.9)
        }
    }

    private func resizeHandleGesture(corner: Int) -> some Gesture {
        let rect = selectionRect
        let pivot = originalStickerRect ?? rect
        func point(_ index: Int) -> CGPoint {
            CGPoint(x: ((index.isMultiple(of: 2) ? rect.minX : rect.maxX) - pivot.minX) * side,
                    y: ((index < 2 ? rect.minY : rect.maxY) - pivot.minY) * side)
        }
        let baseline = JournalPhotoTransform(scale: mark.effectiveScale, rotation: mark.effectiveRotation,
                                             offset: mark.effectiveOffset)
        func resized(_ translation: CGSize) -> JournalPhotoTransform {
            baseline.resized(grabbed: point(corner), opposite: point(3 - corner),
                             travel: translation, side: side, limits: 0.25...4)
        }
        return DragGesture(minimumDistance: 0, coordinateSpace: .named(markCoordinates))
            .updating($handleResize) { value, state, _ in
                state = resized(value.translation)
            }
            .onEnded { value in
                guard value.translation != .zero else { return }
                let result = resized(value.translation)
                var updated = mark
                updated.scale = result.scale
                updated.offsetX = result.offset.width
                updated.offsetY = result.offset.height
                onUpdate(updated)
            }
    }

    private var rotationHandleGesture: some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .named(markCoordinates))
            .updating($handleRotation) { value, state, _ in
                state = rotationDelta(from: value.startLocation, to: value.location)
            }
            .onEnded { value in
                guard value.translation != .zero else { return }
                var updated = mark
                applyRotation(rotationDelta(from: value.startLocation, to: value.location), to: &updated)
                onUpdate(updated)
            }
    }

    private func rotationDelta(from start: CGPoint, to end: CGPoint) -> Angle {
        let pivot = rotationPivot
        let scaled = pivot.scaledCenter(at: mark.effectiveScale)
        let correction = pivot.savedOffsetCorrection(at: mark.effectiveScale, angle: mark.effectiveRotation)
        let offset = mark.effectiveOffset
        let center = CGPoint(x: (scaled.x + offset.width + correction.width) * side,
                             y: (scaled.y + offset.height + correction.height) * side)
        let startAngle = atan2(start.y - center.y, start.x - center.x)
        let endAngle = atan2(end.y - center.y, end.x - center.x)
        return .radians(endAngle - startAngle)
    }

    private var transformGesture: some Gesture {
        DragGesture(coordinateSpace: .named(markCoordinates))
            .updating($drag) { value, state, _ in
                guard isSelected else { return }
                state = relativeTranslation(value.translation)
            }
            .simultaneously(with: MagnifyGesture()
                .updating($magnification) { value, state, _ in
                    guard isSelected else { return }
                    state = value.magnification
                })
            .simultaneously(with: RotateGesture()
                .updating($rotation) { value, state, _ in
                    guard isSelected else { return }
                    state = value.rotation
                })
            .onEnded { value in
                guard isSelected else { onSelect(); return }
                var updated = mark
                if let movement = value.first?.first {
                    let translation = relativeTranslation(movement.translation)
                    updated.offsetX = mark.effectiveOffset.width + translation.width
                    updated.offsetY = mark.effectiveOffset.height + translation.height
                }
                if let zoom = value.first?.second {
                    updated.scale = min(4, max(0.25, mark.effectiveScale * zoom.magnification))
                }
                if let turn = value.second {
                    applyRotation(turn.rotation, to: &updated)
                }
                onUpdate(updated)
            }
    }

    private func applyRotation(_ delta: Angle, to updated: inout JournalMark) {
        let angle = mark.effectiveRotation + delta
        let scale = updated.effectiveScale
        let pivot = rotationPivot
        let before = pivot.savedOffsetCorrection(at: scale, angle: mark.effectiveRotation)
        let after = pivot.savedOffsetCorrection(at: scale, angle: angle)
        let offset = updated.effectiveOffset
        updated.rotationDegrees = angle.degrees
        updated.offsetX = offset.width + before.width - after.width
        updated.offsetY = offset.height + before.height - after.height
    }

    private func relativeTranslation(_ translation: CGSize) -> CGSize {
        CGSize(width: translation.width / max(1, side), height: translation.height / max(1, side))
    }
}

struct JournalMarkArtwork: View {
    let art: JournalMark.Art
    let side: CGFloat
    var usesPageCoordinates = false
    var noteFormat: JournalNoteFormat?
    var shapeKind: JournalShapeKind?

    var body: some View {
        switch art {
        case let .block(rect, red, green, blue):
            JournalShape(kind: shapeKind ?? .rectangle)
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
                let format = noteFormat ?? .standard(for: style)
                Text(text)
                    .font(format.font)
                    .underline(format.underline)
                    .foregroundStyle(format.inkColor)
                    .multilineTextAlignment(.leading)
                    .minimumScaleFactor(0.6)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .frame(width: rect.width * side, height: rect.height * side,
                           alignment: style == "tape" ? .leading : .topLeading)
                    .background { JournalNoteSurface(style: style, fill: format.fillColor(for: style)) }
                    .position(x: rect.midX * side, y: rect.midY * side)
            }
        case let .ink(data, canvasWidth):
            if let drawing = try? PKDrawing(data: data), canvasWidth > 0, !drawing.bounds.isEmpty {
                let bounds = usesPageCoordinates
                    ? drawing.bounds.integral
                    : CGRect(x: 0, y: 0, width: canvasWidth, height: canvasWidth)
                let displayScale = side / canvasWidth
                Image(uiImage: drawing.image(from: bounds, scale: min(2, 4096 / max(bounds.width, bounds.height))))
                    .resizable()
                    .frame(width: bounds.width * displayScale, height: bounds.height * displayScale)
                    .position(x: bounds.midX * displayScale, y: bounds.midY * displayScale)
            }
        }
    }

}

private struct JournalNoteSurface: View {
    let style: String
    let fill: Color

    var body: some View {
        switch style {
        case "tape":
            GeometryReader { geometry in
                let width = geometry.size.width
                let height = geometry.size.height
                let tooth = min(5, width / 8)
                Path { path in
                    path.move(to: CGPoint(x: tooth, y: 0))
                    path.addLine(to: CGPoint(x: width - tooth, y: 0))
                    for index in 1...8 {
                        path.addLine(to: CGPoint(x: index.isMultiple(of: 2) ? width - tooth : width,
                                                 y: height * CGFloat(index) / 8))
                    }
                    path.addLine(to: CGPoint(x: tooth, y: height))
                    for index in (0..<8).reversed() {
                        path.addLine(to: CGPoint(x: index.isMultiple(of: 2) ? tooth : 0,
                                                 y: height * CGFloat(index) / 8))
                    }
                    path.closeSubpath()
                }
                .fill(fill.opacity(0.78))
            }
        case "label":
            RoundedRectangle(cornerRadius: 14).fill(fill)
        default:
            RoundedRectangle(cornerRadius: 3)
                .fill(fill)
                .shadow(color: .black.opacity(0.17), radius: 2, x: 0, y: 2)
                .overlay {
                    RoundedRectangle(cornerRadius: 3).strokeBorder(.black.opacity(0.11))
                }
        }
    }
}

struct JournalStickerImage: View {
    let name: String
    let assetName: String?

    private var imageSize: CGSize? {
        if let assetName, let image = UIImage(named: assetName) {
            return image.size
        }
        return UIImage(systemName: name)?.size
    }

    func fittedRect(in rect: CGRect) -> CGRect {
        guard let imageSize, imageSize.width > 0, imageSize.height > 0 else { return rect }
        let scale = min(rect.width / imageSize.width, rect.height / imageSize.height)
        let width = imageSize.width * scale
        let height = imageSize.height * scale
        return CGRect(x: rect.midX - width / 2, y: rect.midY - height / 2, width: width, height: height)
    }

    var body: some View {
        if let assetName, UIImage(named: assetName) != nil {
            Image(assetName).renderingMode(.original).resizable().scaledToFit()
        } else {
            Image(systemName: name).resizable().scaledToFit().foregroundStyle(Color.curioAction)
        }
    }
}

struct JournalNoteComposer: View {
    @Binding var text: String
    @Binding var format: JournalNoteFormat
    let style: String
    let existing: Bool
    let onDone: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    HStack {
                        Picker("Font", selection: $format.family) {
                            ForEach(JournalNoteFormat.Family.allCases, id: \.self) { family in
                                Text(family.rawValue).tag(family)
                            }
                        }
                        Spacer()
                        Stepper(value: $format.size, in: 10...48) {
                            Text("\(format.size) pt").monospacedDigit()
                        }
                        .fixedSize()
                    }

                    HStack(spacing: 12) {
                        formatToggle("Bold", icon: "bold", value: $format.bold)
                        formatToggle("Italic", icon: "italic", value: $format.italic)
                        formatToggle("Underline", icon: "underline", value: $format.underline)
                        Spacer(minLength: 8)
                        ColorPicker("Text color", selection: Binding(
                            get: { format.inkColor },
                            set: { format.ink = JournalColor($0) }
                        ), supportsOpacity: false)
                        .labelsHidden()
                        ColorPicker("Background color", selection: Binding(
                            get: { format.fillColor(for: style) },
                            set: { format.fill = JournalColor($0) }
                        ), supportsOpacity: false)
                        .labelsHidden()
                    }

                    Group {
                        if existing {
                            Text(text)
                                .underline(format.underline)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        } else {
                            TextEditor(text: $text)
                                .scrollContentBackground(.hidden)
                                .frame(minHeight: 120)
                                .accessibilityLabel("Note text")
                        }
                    }
                    .font(format.font)
                    .foregroundStyle(format.inkColor)
                    .padding(12)
                    .background { JournalNoteSurface(style: style, fill: format.fillColor(for: style)) }
                }
                .padding()
            }
            .curioNavigationTitle(existing ? "Format text box" : "New text box")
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

    private func formatToggle(_ title: String, icon: String, value: Binding<Bool>) -> some View {
        Toggle(isOn: value) {
            Label(title, systemImage: icon).labelStyle(.iconOnly)
        }
        .toggleStyle(.button)
        .accessibilityLabel(title)
    }
}

struct JournalInvitationCover: View {
    let store: CurioStore
    let thread: CurioThread
    @Environment(\.horizontalSizeClass) private var sizeClass
    @Environment(\.dynamicTypeSize) private var dynamicType

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { clock in
            let spread = sizeClass == .regular && !dynamicType.isAccessibilitySize
            let layout = spread
                ? AnyLayout(HStackLayout(alignment: .center, spacing: 24))
                : AnyLayout(VStackLayout(alignment: .leading, spacing: 10))

            ScrollView {
                layout {
                    coverPhoto(wide: spread)
                        .frame(maxWidth: .infinity)

                    VStack(alignment: .leading, spacing: 10) {
                        Text(thread.prompt)
                            .font(.curio(.title2, size: 28))
                            .fixedSize(horizontal: false, vertical: true)
                            .accessibilityAddTraits(.isHeader)
                        status(at: clock.date)
                            .font(.curio(.subheadline))
                            .foregroundStyle(Color.curioSecondary)
                        if thread.expiresAt > clock.date && !thread.isFull {
                            Button {
                                store.path.append(.join(thread.id))
                            } label: {
                                Text("Join with a photo")
                                    .font(.curio(.headline))
                                    .fixedSize(horizontal: false, vertical: true)
                                    .frame(maxWidth: .infinity, minHeight: 46)
                                    .padding(.horizontal, 14)
                            }
                            .buttonStyle(.plain)
                            .background(Color(hex: 0xDFB150), in: RoundedRectangle(cornerRadius: 8))
                            .overlay { RoundedRectangle(cornerRadius: 8).strokeBorder(Color.curioPencilBrown) }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(22)
                .background(Color.curioCanvas, in: RoundedRectangle(cornerRadius: 12))
                .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(Color.curioEdge) }
                .shadow(color: Color.curioPencilBrown.opacity(0.16), radius: 8, y: 5)
                .frame(maxWidth: 900)
                .padding(16)
                .frame(maxWidth: .infinity)
            }
        }
        .foregroundStyle(Color.curioInk)
        .background(Color(hex: 0xEAE2D4).ignoresSafeArea())
        .navigationTitle("Invitation")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .toolbarBackground(Color.curioCanvas, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .principal) {
                CurioPageHeading(page: .discover, compact: true)
            }
        }
    }

    private func coverPhoto(wide: Bool) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            GeometryReader { geometry in
                if let photo = thread.photos.first(where: { $0.userID == thread.creatorID }) {
                    PhotoTile(photo: photo, name: "")
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .clipped()
                        .accessibilityLabel("Cover photo")
                } else {
                    Rectangle().fill(Color.curioEmpty)
                        .overlay { Image(systemName: "photo").accessibilityHidden(true) }
                        .accessibilityLabel("Cover photo unavailable")
                }
            }
            .aspectRatio(wide ? 1.2 : 1.56, contentMode: .fit)
            Text("\(store.name(for: thread.creatorID))’s photo")
                .font(.curio(.caption))
                .foregroundStyle(Color.curioPencilBrown)
        }
        .padding(8)
        .background(Color(hex: 0xFFFDF7))
        .shadow(color: Color.curioPencilBrown.opacity(0.24), radius: 4, y: 3)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(Color(hex: 0xDFB150).opacity(0.45))
                .frame(width: 68, height: 16)
                .rotationEffect(.degrees(3))
                .offset(y: -7)
                .accessibilityHidden(true)
                .allowsHitTesting(false)
        }
        .rotationEffect(.degrees(-1.5))
    }

    private func status(at now: Date) -> Text {
        if thread.expiresAt <= now { return Text("Journal closed") }
        if thread.isFull { return Text("Journal full · \(thread.participantCount) of 9 joined") }
        let minutes = max(1, Int(ceil(thread.expiresAt.timeIntervalSince(now) / 60)))
        let count = Text("\(thread.participantCount) of 9 joined · ")
        let time = Text("\(minutes) min left")
        let emphasizedTime = minutes <= 5 ? time.bold().foregroundColor(.curioPencilBrown) : time
        return Text("\(count)\(emphasizedTime)")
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
        canvas.contentInsetAdjustmentBehavior = .never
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

        override func layoutSubviews() {
            super.layoutSubviews()
            if contentSize != bounds.size {
                contentSize = bounds.size
            }
        }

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
