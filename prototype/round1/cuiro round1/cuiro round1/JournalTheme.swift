import SwiftUI

enum JournalThemeID: String, Codable, CaseIterable, Identifiable {
    case dailyNotebook = "daily-notebook"
    case playfulDoodle = "playful-doodle"
    case botanicalScrapbook = "botanical-scrapbook"

    var id: Self { self }

    var title: String {
        switch self {
        case .dailyNotebook: "Daily notebook"
        case .playfulDoodle: "Playful doodle"
        case .botanicalScrapbook: "Botanical scrapbook"
        }
    }

    var subtitle: String {
        switch self {
        case .dailyNotebook: "Quiet lines and everyday icons"
        case .playfulDoodle: "Bright color and lively characters"
        case .botanicalScrapbook: "Warm paper and pressed plants"
        }
    }

    var recommendedPaperHex: String {
        switch self {
        case .dailyNotebook: "FFF9EC"
        case .playfulDoodle: "F8E8F0"
        case .botanicalScrapbook: "ECDEBF"
        }
    }

    var recommendedPattern: JournalPatternID {
        switch self {
        case .dailyNotebook: .horizontalLines
        case .playfulDoodle: .dots
        case .botanicalScrapbook: .none
        }
    }

    var accentHex: String {
        switch self {
        case .dailyNotebook: "53758C"
        case .playfulDoodle: "D54E86"
        case .botanicalScrapbook: "725A3A"
        }
    }

    var stickerChoices: [JournalStickerChoice] {
        Self.stickerPacks[rawValue, default: []] + symbolChoices
    }

    private static let stickerPacks: [String: [JournalStickerChoice]] = {
        guard let url = Bundle.main.url(forResource: "JournalStickerPacks", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return [:] }
        return (try? JSONDecoder().decode([String: [JournalStickerChoice]].self, from: data)) ?? [:]
    }()

    private var symbolChoices: [JournalStickerChoice] {
        switch self {
        case .dailyNotebook:
            [
                JournalStickerChoice(id: "sun.max.fill", label: "Sun", assetName: nil),
                JournalStickerChoice(id: "cup.and.saucer.fill", label: "Coffee", assetName: nil),
                JournalStickerChoice(id: "camera.fill", label: "Camera", assetName: nil),
                JournalStickerChoice(id: "umbrella.fill", label: "Umbrella", assetName: nil)
            ]
        case .playfulDoodle:
            [
                JournalStickerChoice(id: "figure.dance", label: "Dance", assetName: nil),
                JournalStickerChoice(id: "heart.fill", label: "Love", assetName: nil),
                JournalStickerChoice(id: "sparkles", label: "Sparkles", assetName: nil),
                JournalStickerChoice(id: "dog.fill", label: "Dog", assetName: nil)
            ]
        case .botanicalScrapbook:
            Self.stickerPacks[rawValue] == nil ? [
                JournalStickerChoice(id: "spanish-jasmine", label: "Jasmine", assetName: "plant-spanish-jasmine")
            ] : []
        }
    }
}

struct JournalStickerChoice: Identifiable, Hashable, Decodable {
    let id: String
    let label: String
    let assetName: String?
}

enum JournalPatternID: String, Codable, CaseIterable, Identifiable {
    case none
    case dots
    case grid
    case horizontalLines = "horizontal-lines"
    case diagonalLines = "diagonal-lines"

    var id: Self { self }

    var title: String {
        switch self {
        case .none: "None"
        case .dots: "Dots"
        case .grid: "Grid"
        case .horizontalLines: "Lines"
        case .diagonalLines: "Diagonal"
        }
    }
}

enum JournalLayoutID: String, Codable, CaseIterable, Identifiable {
    case alternating
    case leftAligned = "left-aligned"
    case rightAligned = "right-aligned"
    case twoColumn = "two-column"
    case organic

    var id: Self { self }

    var title: String {
        switch self {
        case .alternating: "Alternating"
        case .leftAligned: "Left"
        case .rightAligned: "Right"
        case .twoColumn: "Two columns"
        case .organic: "Organic"
        }
    }
}

struct JournalAppearanceSnapshot: Codable, Hashable {
    var schemaVersion: Int
    var themeVersion: Int
    var themeID: JournalThemeID
    var layoutID: JournalLayoutID
    var baseColorHex: String
    var patternID: JournalPatternID
    var patternColorHex: String
    var patternOpacity: Double
    var patternSpacing: Double
    var lineWidth: Double
    var textureID: String
    var textureVersion: Int
    var layoutSeed: UInt64
    var explicitlyChangedPaper: Bool
    var explicitlyChangedPattern: Bool

    nonisolated static let compatibilityDefault = JournalAppearanceSnapshot(
        schemaVersion: 1,
        themeVersion: 1,
        themeID: .dailyNotebook,
        layoutID: .alternating,
        baseColorHex: JournalThemeID.dailyNotebook.recommendedPaperHex,
        patternID: JournalThemeID.dailyNotebook.recommendedPattern,
        patternColorHex: "49392F",
        patternOpacity: 0.075,
        patternSpacing: 24,
        lineWidth: 0.6,
        textureID: "generated-paper-grain-v1",
        textureVersion: 1,
        layoutSeed: 1,
        explicitlyChangedPaper: false,
        explicitlyChangedPattern: false
    )

    static func recommended(for theme: JournalThemeID) -> JournalAppearanceSnapshot {
        var snapshot = compatibilityDefault
        snapshot.themeID = theme
        snapshot.baseColorHex = theme.recommendedPaperHex
        snapshot.patternID = theme.recommendedPattern
        snapshot.patternColorHex = theme.accentHex
        snapshot.textureID = "\(theme.rawValue)-texture-v1"
        snapshot.layoutSeed = UInt64.random(in: 1...UInt64.max)
        return snapshot
    }

    mutating func selectTheme(_ theme: JournalThemeID) {
        themeID = theme
        textureID = "\(theme.rawValue)-texture-v1"
        if !explicitlyChangedPaper {
            baseColorHex = theme.recommendedPaperHex
        }
        if !explicitlyChangedPattern {
            patternID = theme.recommendedPattern
            patternColorHex = theme.accentHex
        }
    }
}

extension Color {
    init(journalHex: String) {
        let normalized = journalHex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        let value = UInt64(normalized, radix: 16) ?? 0xFFF9EC
        self.init(
            .sRGB,
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255,
            opacity: 1
        )
    }

    var journalHex: String {
        let resolved = UIColor(self)
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        resolved.getRed(&red, green: &green, blue: &blue, alpha: nil)
        return String(format: "%02X%02X%02X", Int(red * 255), Int(green * 255), Int(blue * 255))
    }
}
