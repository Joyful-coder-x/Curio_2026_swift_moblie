import SwiftUI
import UIKit

extension Font {
    static func curio(_ style: TextStyle, size: CGFloat? = nil) -> Font {
        let baseSize: CGFloat
        switch style {
        case .largeTitle: baseSize = 38
        case .title: baseSize = 32
        case .title2: baseSize = 26
        case .title3: baseSize = 23
        case .body, .headline: baseSize = 19
        case .callout: baseSize = 18
        case .subheadline: baseSize = 17
        case .footnote: baseSize = 15
        case .caption: baseSize = 14
        case .caption2: baseSize = 13
        @unknown default: baseSize = 19
        }
        return .custom("PatrickHand-Regular", size: size ?? baseSize, relativeTo: style)
    }
}

struct CurioPageHeading: View {
    enum Page {
        case home, discover, inbox, mine

        var title: LocalizedStringKey {
            switch self {
            case .home: "Home"
            case .discover: "Discover"
            case .inbox: "Inbox"
            case .mine: "Mine"
            }
        }

        var asset: String {
            switch self {
            case .home: "CurioTitleHome"
            case .discover: "CurioTitleDiscover"
            case .inbox: "CurioTitleInbox"
            case .mine: "CurioTitleMine"
            }
        }
    }

    let page: Page
    var compact = false
    @Environment(\.locale) private var locale
    @Environment(\.dynamicTypeSize) private var dynamicType
    @ScaledMetric(relativeTo: .title) private var artworkHeight = 46.0

    var body: some View {
        let height = compact ? min(26, artworkHeight) : artworkHeight
        ViewThatFits(in: .horizontal) {
            if !dynamicType.isAccessibilitySize, locale.language.languageCode?.identifier == "en",
               let image = UIImage(named: page.asset), image.size.height > 0 {
                Image(uiImage: image)
                    .renderingMode(.original)
                    .resizable()
                    .scaledToFit()
                    .frame(width: height * image.size.width / image.size.height, height: height)
            }
            Text(page.title)
                .font(.curio(compact ? .headline : .largeTitle))
                .foregroundStyle(Color.curioInk)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(page.title))
        .accessibilityAddTraits(.isHeader)
    }
}

extension View {
    func curioNavigationTitle(_ title: LocalizedStringKey) -> some View {
        navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .font(.curio(.headline))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .accessibilityAddTraits(.isHeader)
                }
            }
    }

}

struct CurioSegments<Option: Hashable>: View {
    let choices: [Option]
    @Binding var selection: Option
    let label: LocalizedStringKey
    let title: (Option) -> LocalizedStringKey
    @Environment(\.dynamicTypeSize) private var dynamicType

    var body: some View {
        let layout = dynamicType.isAccessibilitySize && choices.count > 2
            ? AnyLayout(VStackLayout(spacing: 4))
            : AnyLayout(HStackLayout(spacing: 4))
        layout {
            ForEach(choices, id: \.self) { option in
                let selected = option == selection
                Button {
                    selection = option
                } label: {
                    Text(title(option))
                        .font(.curio(.subheadline))
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.vertical, 5)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .foregroundStyle(Color.curioInk)
                        .background(selected ? Color.curioPaper : Color.clear, in: RoundedRectangle(cornerRadius: 12))
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .padding(3)
        .background(Color.curioInk.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .contain)
        .accessibilityLabel(Text(label))
    }
}
