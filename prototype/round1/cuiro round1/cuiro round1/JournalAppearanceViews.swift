import SwiftUI

struct JournalThemeCatalog: Codable {
    struct Descriptor: Codable, Identifiable {
        let id: JournalThemeID
        let title: String
        let recommendedPaperHex: String
        let recommendedPattern: JournalPatternID
    }

    let schemaVersion: Int
    let themes: [Descriptor]

    static func load() -> JournalThemeCatalog? {
        guard let url = Bundle.main.url(forResource: "JournalThemes", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(JournalThemeCatalog.self, from: data)
    }
}

struct JournalAppearanceEditor: View {
    @Binding var appearance: JournalAppearanceSnapshot
    @State private var paperColor: Color
    @State private var patternColor: Color

    init(appearance: Binding<JournalAppearanceSnapshot>) {
        _appearance = appearance
        _paperColor = State(initialValue: Color(journalHex: appearance.wrappedValue.baseColorHex))
        _patternColor = State(initialValue: Color(journalHex: appearance.wrappedValue.patternColorHex))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            JournalEditorSectionTitle(number: 1, title: "Choose a journal theme")
            ForEach(JournalThemeID.allCases) { theme in
                Button {
                    appearance.selectTheme(theme)
                    if !appearance.explicitlyChangedPaper {
                        paperColor = Color(journalHex: appearance.baseColorHex)
                    }
                    if !appearance.explicitlyChangedPattern {
                        patternColor = Color(journalHex: appearance.patternColorHex)
                    }
                } label: {
                    JournalThemeRow(theme: theme, isSelected: appearance.themeID == theme)
                }
                .buttonStyle(.plain)
            }

            DisclosureGroup("Paper & background") {
                VStack(alignment: .leading, spacing: 10) {
                    ColorPicker("Paper color", selection: $paperColor, supportsOpacity: false)
                        .onChange(of: paperColor) {
                            appearance.baseColorHex = paperColor.journalHex
                            appearance.explicitlyChangedPaper = true
                        }
                    Picker("Paper pattern", selection: $appearance.patternID) {
                        ForEach(JournalPatternID.allCases) { pattern in
                            Text(pattern.title).tag(pattern)
                        }
                    }
                    .onChange(of: appearance.patternID) {
                        appearance.explicitlyChangedPattern = true
                    }
                    if appearance.patternID != .none {
                        ColorPicker("Pattern color", selection: $patternColor, supportsOpacity: false)
                            .onChange(of: patternColor) {
                                appearance.patternColorHex = patternColor.journalHex
                                appearance.explicitlyChangedPattern = true
                            }
                    }
                }
                .padding(.vertical, 6)
            }

            JournalPaperBackground(appearance: appearance)
                .frame(height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .overlay {
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.curioEdge)
                }

            JournalEditorSectionTitle(number: 3, title: "Choose a photo layout")
            Picker("Photo layout", selection: $appearance.layoutID) {
                ForEach(JournalLayoutID.allCases) { layout in
                    Text(layout.title).tag(layout)
                }
            }
            .pickerStyle(.menu)
        }
    }
}

struct JournalEditorSectionTitle: View {
    let number: Int
    let title: LocalizedStringKey

    var body: some View {
        HStack(spacing: 8) {
            Text("\(number)")
                .font(.curio(.caption).bold())
                .foregroundStyle(.white)
                .frame(width: 24, height: 24)
                .background(Color.curioAction, in: Circle())
            Text(title)
                .font(.curio(.headline))
        }
    }
}

struct JournalThemeRow: View {
    let theme: JournalThemeID
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(journalHex: theme.recommendedPaperHex))
                .frame(width: 46, height: 46)
                .overlay {
                    Image(systemName: theme == .botanicalScrapbook ? "leaf.fill" : theme == .playfulDoodle ? "scribble.variable" : "book.pages.fill")
                        .foregroundStyle(Color(journalHex: theme.accentHex))
                }
            VStack(alignment: .leading, spacing: 2) {
                Text(theme.title).font(.curio(.subheadline).bold())
                Text(theme.subtitle).font(.curio(.caption)).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(isSelected ? Color.curioAction : Color.curioSecondary)
        }
        .padding(10)
        .background(Color.curioPaper, in: RoundedRectangle(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.curioAction : Color.curioEdge, lineWidth: isSelected ? 2 : 1)
        }
    }
}

struct JournalPaperBackground: View {
    let appearance: JournalAppearanceSnapshot

    var body: some View {
        Canvas { context, size in
            let base = Color(journalHex: appearance.baseColorHex)
            context.fill(Path(CGRect(origin: .zero, size: size)), with: .color(base))
            drawPattern(context: &context, size: size)
        }
        .accessibilityHidden(true)
    }

    private func drawPattern(context: inout GraphicsContext, size: CGSize) {
        guard appearance.patternID != .none else { return }
        let color = Color(journalHex: appearance.patternColorHex).opacity(appearance.patternOpacity)
        let spacing = max(12, appearance.patternSpacing)
        var path = Path()

        switch appearance.patternID {
        case .none:
            return
        case .dots:
            stride(from: 0.0, through: size.width, by: spacing).forEach { x in
                stride(from: 0.0, through: size.height, by: spacing).forEach { y in
                    path.addEllipse(in: CGRect(x: x - 1.2, y: y - 1.2, width: 2.4, height: 2.4))
                }
            }
            context.fill(path, with: .color(color))
        case .grid:
            stride(from: 0.0, through: size.width, by: spacing).forEach { x in
                path.move(to: CGPoint(x: x, y: 0)); path.addLine(to: CGPoint(x: x, y: size.height))
            }
            stride(from: 0.0, through: size.height, by: spacing).forEach { y in
                path.move(to: CGPoint(x: 0, y: y)); path.addLine(to: CGPoint(x: size.width, y: y))
            }
            context.stroke(path, with: .color(color), lineWidth: appearance.lineWidth)
        case .horizontalLines:
            stride(from: 0.0, through: size.height, by: spacing).forEach { y in
                path.move(to: CGPoint(x: 0, y: y)); path.addLine(to: CGPoint(x: size.width, y: y))
            }
            context.stroke(path, with: .color(color), lineWidth: appearance.lineWidth)
        case .diagonalLines:
            stride(from: -size.height, through: size.width, by: spacing).forEach { x in
                path.move(to: CGPoint(x: x, y: size.height)); path.addLine(to: CGPoint(x: x + size.height, y: 0))
            }
            context.stroke(path, with: .color(color), lineWidth: appearance.lineWidth)
        }
    }
}

private struct JournalThemeNativePreview: View {
    let theme: JournalThemeID

    private var appearance: JournalAppearanceSnapshot {
        var value = JournalAppearanceSnapshot.recommended(for: theme)
        value.layoutSeed = 42
        return value
    }

    var body: some View {
        ZStack {
            JournalPaperBackground(appearance: appearance)
                .ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text(theme.title)
                        .font(.curio(.caption).bold())
                        .foregroundStyle(Color(journalHex: theme.accentHex))
                    Text("What made you pause today?")
                        .font(.curio(.largeTitle).bold())
                        .foregroundStyle(Color.curioInk)
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white.opacity(0.72))
                        .aspectRatio(1, contentMode: .fit)
                        .overlay {
                            Image(systemName: theme == .botanicalScrapbook ? "leaf.fill" : theme == .playfulDoodle ? "figure.dance" : "camera.fill")
                                .resizable()
                                .scaledToFit()
                                .padding(72)
                                .foregroundStyle(Color(journalHex: theme.accentHex))
                        }
                    HStack {
                        ForEach(theme.stickerChoices.prefix(3)) { sticker in
                            JournalStickerImage(name: sticker.id, assetName: sticker.assetName)
                                .frame(width: 64, height: 64)
                        }
                    }
                    Text("Maya's first page")
                        .font(.curio(.headline))
                        .padding(12)
                        .background(Color.white.opacity(0.62), in: RoundedRectangle(cornerRadius: 8))
                }
                .padding(22)
            }
        }
    }
}

#Preview("Round 2 · Daily notebook") {
    JournalThemeNativePreview(theme: .dailyNotebook)
}

#Preview("Round 2 · Playful doodle") {
    JournalThemeNativePreview(theme: .playfulDoodle)
}

#Preview("Round 2 · Botanical scrapbook") {
    JournalThemeNativePreview(theme: .botanicalScrapbook)
}
