# CURIO typography

December 11, 2026 — The home screen now uses the live Patrick Hand slogan “Stay Curious” in pencil brown above “Active”. This supersedes the Discover image on the home screen. Discover remains a feed filter and the compact invitation heading.

Use the approved second lettering study where the four English page headings appear. Each original-color transparent PNG is in the PencilTitles group of Assets.xcassets. The asset names are CurioTitleHome, CurioTitleDiscover, CurioTitleInbox and CurioTitleMine. Preserve the aspect ratio, pencil grain, natural baseline and ochre dots. Each asset represents an entire word.

Use warm ivory #FEF8EC (sRGB 254, 248, 236) to reproduce the lettering study’s paper. This is the most frequent pixel in the top 100 rows of the approved 1536 × 1024 study. The original paper has subtle variations. Transparent title exports let the existing page show through.

Use Patrick Hand Regular for all other app-controlled interface text, including navigation labels, buttons, prompts, body text, fields, captions, empty states and settings. Use it as the default for new notes. Preserve explicit styles already saved in journal content. The four title images apply only to their corresponding English page headings. Other headings and localized titles use live text. For characters outside the font, allow the iOS system fallback. Retain native system dialogs and keyboard behavior.

## Instruction for Xcode Codex

Inspect the active SwiftUI target and its font registration. Bundle the existing PatrickHand-Regular.ttf from resources/journal-shared/fonts once, retain its OFL notice and register it with iOS. Use the verified PostScript name PatrickHand-Regular. Define shared semantic text styles using Font.custom(_:size:relativeTo:) for Dynamic Type. Replace the four English page headings with the corresponding CurioTitle image at comparable optical heights. Use original colors, scaled-to-fit sizing and a localized VoiceOver heading label. Keep tab labels as live text. Apply Patrick Hand across the remaining app-controlled UI. For very large accessibility sizes, use a live heading when the artwork cannot fit. Use #FEF8EC for the approved paper treatment. Preserve theme-specific canvas backgrounds and previously saved artwork. Build and test in an iPhone simulator. Verify font registration, all four screens, large Dynamic Type, VoiceOver labels, and mixed English/Chinese text. Record changes, references and results in the project logs.
