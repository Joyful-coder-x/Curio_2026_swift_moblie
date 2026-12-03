import SwiftUI
import PencilKit
import UIKit

// A section belongs to one photo slot. Its ordered marks each have their own author.
struct JournalMark: Codable, Identifiable {
    enum Art: Codable {
        case ink(data: Data, canvasWidth: CGFloat)
        case block(rect: CGRect, red: CGFloat, green: CGFloat, blue: CGFloat)
        case botanical(name: String, rect: CGRect)
    }
    let id: UUID
    let photoOwner: String
    let author: String
    var art: Art
}

enum PaintMode: String, CaseIterable {
    case browse = "View", ink = "Draw", square = "Square", rectangle = "Rectangle", botanical = "Sticker"
}

struct JournalArtView: View {
    let store: CurioStore
    let threadID: String
    @State private var photoOwner = ""
    @State private var mode = PaintMode.browse
    @State private var activeInk = UUID()
    @State private var paint = Color.brown
    @State private var selectedSticker: UUID?
    @GestureState private var magnification: CGFloat = 1
    @State private var stickerName = "spanish-jasmine"
    @State private var draftRect: CGRect?

    private let stickerNames = ["spanish-jasmine", "didelta", "commons-125350637", "commons-125357782",
                                "commons-125619694", "commons-125966425", "commons-125982129", "commons-126246930",
                                "commons-126479770", "commons-126503261", "commons-131287479", "commons-131882094"]

    var body: some View {
        if let thread = store.thread(id: threadID), store.isMember(of: thread),
           let photo = thread.photos.first(where: { $0.userID == photoOwner }) ?? thread.photos.first {
            TimelineView(.periodic(from: .now, by: 1)) { clock in
                let editable = clock.date < thread.expiresAt
                Group {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(thread.prompt).font(.headline)
                        Picker("Photo", selection: Binding(get: { photo.userID }, set: {
                            photoOwner = $0
                            endGesture()
                        })) {
                            ForEach(thread.photos) { item in
                                Text(store.name(for: item.userID)).tag(item.userID)
                            }
                        }
                        artboard(photo, editable: editable)
                        if editable {
                            Picker("Tool", selection: $mode) {
                                ForEach(PaintMode.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                            }
                            .pickerStyle(.menu)
                            if mode == .square || mode == .rectangle {
                                ColorPicker("Fill color", selection: $paint, supportsOpacity: false)
                                Text("Drag across the page to set the size.").font(.caption)
                            } else if mode == .botanical {
                                Text("Choose a sticker, then drag on the page to place and size it.").font(.caption)
                                ScrollView(.horizontal) {
                                    HStack {
                                        ForEach(stickerNames, id: \.self) { name in
                                            Button { stickerName = name } label: {
                                                Image("plant-" + name).resizable().scaledToFit().frame(width: 48, height: 56)
                                            }
                                            .padding(3)
                                            .background(stickerName == name ? Color.accentColor.opacity(0.2) : .clear)
                                            .accessibilityLabel(name)
                                        }
                                    }
                                }
                            }
                        }
                    }.padding()
                }
                .onChange(of: editable) { if !editable { mode = .browse; endGesture() } }
            }
            .navigationTitle("Journal canvas")
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: mode) { endGesture() }
        }
    }

    private func endGesture() {
        selectedSticker = nil
        activeInk = UUID()
        draftRect = nil
    }

    private func artboard(_ photo: CurioPhoto, editable: Bool) -> some View {
        GeometryReader { geometry in
            let side = geometry.size.width
            let inkID = activeInk
            ZStack {
                Color(red: 0.93, green: 0.87, blue: 0.74)
                Group {
                    if let bytes = photo.imageData, let image = UIImage(data: bytes) {
                        Image(uiImage: image).resizable().scaledToFit()
                    } else {
                        Image(systemName: photo.symbol).resizable().scaledToFit().foregroundStyle(Color.curio(photo.colorName))
                    }
                }.padding(side * 0.18)
                ForEach(store.journalMarks[threadID, default: []].filter { $0.photoOwner == photo.userID }) { mark in
                    if !(editable && mode == .ink && mark.id == activeInk) {
                        if editable, mode == .browse, mark.author == store.selectedUserID,
                           case let .botanical(name, rect) = mark.art {
                            let selected = selectedSticker == mark.id
                            let bounds = selected ? resized(rect, by: magnification) : rect
                            Image("plant-" + name).resizable().scaledToFit()
                                .frame(width: bounds.width * side, height: bounds.height * side)
                                .contentShape(Rectangle())
                                .overlay { if selected { Rectangle().strokeBorder(.tint, lineWidth: 1) } }
                                .onTapGesture { selectedSticker = mark.id }
                                .simultaneousGesture(MagnifyGesture()
                                    .onChanged { _ in selectedSticker = mark.id }
                                    .updating($magnification) { value, factor, _ in factor = value.magnification }
                                    .onEnded { value in
                                        var updated = mark
                                        updated.art = .botanical(name: name, rect: resized(rect, by: value.magnification))
                                        store.saveMark(updated, threadID: threadID)
                                    })
                                .position(x: bounds.midX * side, y: bounds.midY * side)
                        } else {
                            artwork(mark.art, side: side).allowsHitTesting(false)
                        }
                    }
                }
                if editable && mode == .ink {
                    JournalInkCanvas { data, width in
                        store.saveMark(JournalMark(id: inkID, photoOwner: photo.userID, author: store.selectedUserID,
                                                   art: .ink(data: data, canvasWidth: width)), threadID: threadID)
                    }.id(inkID)
                } else if editable && mode != .browse {
                    if let draftRect { artwork(patch(draftRect), side: side) }
                    Color.clear.contentShape(Rectangle()).gesture(DragGesture(minimumDistance: 1)
                        .onChanged { draftRect = dragRect($0, side: side) }
                        .onEnded { value in
                            let rect = dragRect(value, side: side)
                            draftRect = nil
                            guard rect.width > 0 && rect.height > 0 else { return }
                            store.saveMark(JournalMark(id: UUID(), photoOwner: photo.userID, author: store.selectedUserID,
                                                       art: patch(rect)), threadID: threadID)
                        })
                }
            }.clipped()
            .onChange(of: side) { endGesture() }
        }.aspectRatio(1, contentMode: .fit)
    }

    private func dragRect(_ value: DragGesture.Value, side: CGFloat) -> CGRect {
        func unit(_ p: CGFloat) -> CGFloat { min(1, max(0, p / max(1, side))) }
        let x = unit(value.startLocation.x), y = unit(value.startLocation.y)
        var dx = unit(value.location.x) - x, dy = unit(value.location.y) - y
        if mode == .square {
            let length = min(abs(dx), abs(dy))
            dx = dx < 0 ? -length : length
            dy = dy < 0 ? -length : length
        }
        return CGRect(x: min(x, x + dx), y: min(y, y + dy), width: abs(dx), height: abs(dy))
    }

    private func resized(_ rect: CGRect, by scale: CGFloat) -> CGRect {
        let width = rect.width * scale, height = rect.height * scale
        return CGRect(x: rect.midX - width / 2, y: rect.midY - height / 2, width: width, height: height)
    }

    private func patch(_ rect: CGRect) -> JournalMark.Art {
        if mode == .botanical { return .botanical(name: stickerName, rect: rect) }
        var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0
        UIColor(paint).getRed(&red, green: &green, blue: &blue, alpha: nil)
        return .block(rect: rect, red: red, green: green, blue: blue)
    }

    @ViewBuilder private func artwork(_ art: JournalMark.Art, side: CGFloat) -> some View {
        switch art {
        case let .block(rect, red, green, blue):
            Rectangle().fill(Color(red: Double(red), green: Double(green), blue: Double(blue)))
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: rect.midX * side, y: rect.midY * side)
        case let .botanical(name, rect):
            Image("plant-" + name).resizable().scaledToFit()
                .frame(width: rect.width * side, height: rect.height * side)
                .position(x: rect.midX * side, y: rect.midY * side)
        case let .ink(data, canvasWidth):
            if let drawing = try? PKDrawing(data: data), canvasWidth > 0 {
                let box = CGRect(x: 0, y: 0, width: canvasWidth, height: canvasWidth)
                Image(uiImage: drawing.image(from: box, scale: 2)).resizable().scaledToFit()
            }
        }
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
        init(changed: @escaping (Data, CGFloat) -> Void) { self.changed = changed }
        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            guard canvasView.bounds.width > 0 else { return }
            changed(canvasView.drawing.dataRepresentation(), canvasView.bounds.width)
        }
    }
}
