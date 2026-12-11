# Curio · Color and dimensions

**December 11 navigation.** Main uses Stay Curious, Active, Discover, Following and Mine. Inbox specifications below are retained for the 2.13 snapshot.


![Curio interface palette with twelve labeled sRGB swatches](Curio_Palette.png)

## Paper-inspired UI with hand-drawn pencil iconography

CURIO uses a paper-inspired interface with hand-drawn pencil icons. Warm brown outlines vary in weight, with slight wobbles, open contours, and visible pencil grain. Small ochre accents pick out details such as an envelope flap or a roof edge. Hatching and dots add texture, while transparent interiors let the journal page show through. Familiar silhouettes give each action a distinct visual identity.

This visual system applies to the app shell and its editor controls. The journal paper, decorations, and layouts follow the active journal theme.

| Design dimension | Application |
| --- | --- |
| Paper metaphor | Warm paper surfaces and icons that feel drawn in the margin. |
| Open contours and negative space | Keep recognizable silhouettes with a few strokes and leave interiors transparent. |
| Freehand lines and variable weight | Preserve slight asymmetry, breaks, and tapering at turns and endpoints. |
| Dry-pencil texture | Let grain, directional hatching, and dots follow the object’s shape. |
| Spot color | Use pencil brown `#79593D` for outlines and warm ochre `#DFB150` for details. |
| Action meaning | Use the stacked photos for Insert and a standalone plus for Create New. |

Use the eight PNGs in their original colors. Mark the selected navigation item or journal tool with a short, curved pencil-brown underline below the whole label and expose the selected state to accessibility. The ochre marks are present in the default artwork. [Approved assets and color sampling](Curio_Ochre_Pencil_Icons.md)

## Light appearance

Use these sRGB hex values as named colors in the Xcode asset catalog. The thread’s placeholder tiles draw colors from the contributed photos; the fixed colors below belong to the interface.

| Color name | Hex | Use |
|---|---|---|
| Canvas | `#F3F0E9` | Screen background |
| Paper | `#FFFCF5` | New/open print frame and navigation; active frames interpolate toward Pencil brown as the deadline approaches. |
| Ink | `#49392F` | Titles and prompt captions |
| Plum | `#59434D` | Creative plum swatch only |
| Action | `#79593D` | Primary buttons and filters. |
| Selected | `#49392F` | Existing selection accents elsewhere in the interface |
| Secondary | `#69594B` | Supporting text |
| Edge | `#DFD9CE` | Print outline |
| Received | `#EDE7E0` | Incoming message bubble |
| Sent | `#EBDCC6` | Outgoing message bubble |
| Empty (historical) | `#E9E4DC` | Earlier archive placeholder, superseded December 11 |
| Avatar | `#E3D3CB` | Author initial background |

## Saved journal covers · December 11, 2026

The creator’s photo occupies the center of the 3 × 3 print. Fill each unoccupied square with a solid color from up to five common colors in the contributed photos. Shuffle these colors consistently for each photo set so the cover stays recognizable across visits. Only real contributions count toward the nine places. The owner’s request supersedes the earlier neutral archive slots. Implemented and checked with synthetic images. Visual review of real saved journals remains open.

## Layout dimensions

These are measurements from the current browser prototype in CSS pixels. Use the same numeric values in SwiftUI points as an initial iPhone layout, then test with safe areas and Dynamic Type. Image sizes follow the available content width.

| Element | Initial iOS dimensions |
|---|---|
| Screen content | 22 pt horizontal inset, 16 pt top, 20 pt bottom. Put bottom navigation above the safe area. |
| Discover and Mine | Two flexible columns. 14 pt between columns, 18 pt between rows. Card width = (available width − 44 − 14) / 2. |
| Thread print | 1 pt outer outline and 7 pt inner padding above and beside the square. At 390 pt screen width, each card is 166 pt wide with a 150 × 150 pt photo area. |
| Deadline frame | Over the one-hour window, interpolate the print frame from Paper `#FFFCF5` to Pencil brown `#79593D`. Saved and expired prints use Pencil brown with a light prompt caption. |
| Photo collage | Square aspect ratio; 1 pt internal seams. At 150 pt wide, a 2×2 tile is 74.5 pt and a 3×3 tile is about 49.3 pt. All tiles share one paper frame. |
| Prompt caption | At least 38 pt high including 5 pt padding. Centered 15 pt italic serif. Grow the paper margin for a wrapping prompt. |
| Author and metadata | 19 pt initial avatar, 5 pt gap to the 12 pt author name; 11 pt metadata. First page title 26 pt. |
| Inbox row | 55 pt print thumbnail, 12 pt gap to the title and preview, 14 pt vertical padding, 1 pt divider. Thumbnail padding 3 pt above and beside the photo, 7 pt below. |
| Conversation | 12 pt between entries. Posted photo 118 pt square including its frame. Bubbles up to 78% of available width with 8 pt vertical and 12 pt horizontal padding. |
| Journal detail | Three equal columns, 4 pt gaps, square tiles with 7 pt corner radii. Center the viewer’s contribution in cell five. |
| Creative plum swatch only | 18 pt horizontal and 14 pt vertical padding. |
| Bottom navigation | 8 pt outer padding, 13 pt label. For native controls use at least a 44 × 44 pt hit area and scale text with Dynamic Type. |

The 390 pt example uses the prototype's edge-to-edge mobile viewport. Final native typography at accessibility sizes and dark-appearance colors are open design decisions.

[Current page decisions and open questions](../../prototype/round1/UI_INVENTORY.md) · [Prototype stylesheet](../../prototype/round1/ui/style.css)

## Navigation, journal content, and current action

The navigation tells people where they are, the content shows what the journal is about, and the current action tells them what they can do. Lead with the cover photo in Discover, with the photo and its adjacent question on an invitation, and with the selected object on the editor canvas.

On compact invitation pages, use a short Discover header, the taped print with its attribution on the lower edge, then a 28 pt Patrick Hand question about 10 pt below the print. Follow with the combined participant count and countdown and one ochre join action. Emphasize the time in the last five minutes. Full and closed invitations put a status message in place of joining. Preserve the wider spread on regular-width layouts.

Joining confirmation leads with the user's photo. Place the permanence copy immediately before Add my photo, and use a secondary text action to choose a different photo. Creation progresses from photo to question to style. Group paper color, pattern, and pattern color in an expandable background section. Keep author, participation and time secondary on feed cards and show their question once.

App navigation and the editing toolbar sit on separate ivory surfaces. Plain journal paper uses contrast-aware light or dark app text. Patterned paper gives the header a solid paper backing. Explicit title colors are retained with a contrasting backing when needed, and authored notes keep their own text and paper settings. Keep the account and profile controls together in Mine when reorganizing Settings. Reserve the gear for appearance and notifications once those settings are available; prioritize pending invitations when adding the corresponding Inbox data.

Use a five-second first-impression test on ivory, deep green, and dark grid paper. Ask what the page is asking, what to tap next, and whether joining is still open. Test this on-device before treating the hierarchy as validated.

### Journal rail and brown controls — December 11, 2026

Round 2.17 replaces the centered 220-point rail with nine equal segments above the tool shelf. Each loaded photo unlocks one pencil-brown segment. Remaining segments are light gray (#D1D1D1). The thumb maps the current scrollable distance to the unlocked length. Keep the reader’s place when photos append. The owner chose this over full-length variable sensitivity because an unexplained stop looked stuck. Brown replaces plum for interface actions and profile surfaces. User artwork retains its chosen colors.

### Photo edge rail endpoint — December 11, 2026

The owner's two-photo screenshot clarifies the Round 2.17 endpoint. Once the bottom of the lowest photo print, including its white caption strip, is visible above the tools, the thumb reaches the end of the last unlocked segment. This supersedes measuring progress through trailing paper. If all prints fit at opening, show the unlocked endpoint immediately.
