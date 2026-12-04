# Curio Round 2 — collaborative journal acceptance record

Date: 2026-12-03 (America/New_York)
Scope: local SwiftUI/PencilKit vertical slice; simulator plus connected-development-iPhone deployment when available. Cross-device sync is excluded.

## Baseline

- User work preserved: Xcode `UserInterfaceState.xcuserstate` remained uncommitted and was autostashed/restored while updating from `origin/main`.
- Work order: `docs/plans/Codex_Swift_Journal_iPhone.md`, read from `origin/main` before integration because it was initially absent locally.
- Baseline Xcode build: **FAIL** at `CurioStore.swift:140`, “Covariant 'Self' type cannot be referenced from a stored property initializer.”
- Baseline correction check: replace the stored-property `Self` reference with the concrete final class type, then require a clean Xcode build before Round 2 feature work.

## Acceptance checks written before implementation

| Stage | Checks that must fail before implementation and pass afterward |
| --- | --- |
| R2-01 Theme model/resources | Three stable theme IDs decode offline; each theme exposes a display name, recommended paper color, pattern and theme-specific sticker choices; missing assets have visible SF Symbol fallback. |
| R2-02 Create appearance | Creator flow follows photo → prompt → theme → paper color/pattern → one of five layouts → final publish; switching theme does not overwrite an explicitly changed paper/pattern choice; published thread stores a versioned appearance snapshot and stable layout seed. |
| R2-03 Continuous journal | Member opens one downward-scrolling journal from the normal Home/thread path; creator prompt/photo are first; later accepted photos retain acceptance order; layout anchors depend only on layout, seed and acceptance index; visitor sees invitation cover only. |
| R2-04 Editing/ownership | Member can finger-draw, add a solid square/rectangle, theme sticker and finalized note; only marks whose `author` equals the selected account can be transformed; moving/scaling/rotating preserves mark ID and insertion order; expired journal is read-only. |
| R2-05 Persistence | After publish/join/art mutation, atomic local save succeeds before success is reflected; force-relaunch restores thread photos, appearance, ordering and art; legacy data without appearance receives an explicit compatibility default. |
| R2-06 Build/runtime/deploy | Xcode build succeeds; simulator normal-entry flow completes with native screenshots for all three themes; connected iPhone is detected and installed/launched with existing signing, or the exact trust/unlock/team blocker is recorded. |

## Running results

| Stage | Result | Evidence / remaining gap |
| --- | --- | --- |
| R2-01 Theme model/resources | **PASS (source/build)** | Added three stable Codable theme IDs, recommended colors/patterns, per-theme sticker choices, `JournalThemes.json`, and SF Symbol fallback rendering. The pre-existing full SVG packs were not individually converted into Xcode image sets; Round 2 uses bundled plant assets plus symbol fallbacks. |
| R2-02 Create appearance | **PASS (source/build)** | New-invitation path now orders photo/crop → prompt → theme → paper/pattern → five-layout picker → audience → final publish. Explicit paper/pattern overrides survive theme changes. A versioned appearance snapshot and layout seed are stored on publish. |
| R2-03 Continuous journal | **PASS (source/build); UI walk BLOCKED** | Members route from Home/thread detail into one continuous vertical journal; photos use accepted order and the selected layout. Visitors retain a cover/join view. Full tap-through was not executed because simulator event injection in this environment requires delegated UI interaction and no delegation was authorized. |
| R2-04 Editing/ownership | **PASS (source/build); gestures NOT RUN** | Finger PencilKit drawing, square/rectangle, theme sticker, three note styles, drag/scale/rotation, owner-only transforms, owner-only photo rotation, and expiry read-only gating are implemented. Physical touch/gesture behavior remains to be manually exercised. |
| R2-05 Persistence | **PASS (source inspection/build); relaunch NOT RUN** | Threads, appearance, photos and marks use Codable local files with atomic writes; publish/join/art save before success state; compatibility default covers older thread files. Force-quit/relaunch restoration has not yet been manually confirmed. |
| R2-06 Build/runtime/deploy | **PARTIAL PASS** | Final Xcode build passed for iPhone 17 Simulator and connected `Joyce’s iPhone14` (iOS 27.0.1). The simulator app installed/launched. The physical target built and launched with existing signing (PID 8971), so no trust/team action was requested. Three native preview definitions exist, but Xcode Preview rendering was blocked by duplicate Firebase binary artifact files; therefore no new native screenshots are claimed. |

## Build and deployment evidence

- Baseline failure was corrected by replacing a stored-property `Self.readMarks()` call with `CurioStore.readMarks()`; the final class cannot use covariant `Self` from that initializer.
- Final physical-device build: **PASS**, 2026-12-03, 2.098 seconds after the final note-style change.
- Final iPhone 17 Simulator build: **PASS**, 2026-12-03, 2.562 seconds.
- `JournalArt.swift` live diagnostics: **0 issues**.
- Xcode Preview screenshot blocker: Firebase binary targets (`absl`, `grpcpp`, `openssl_grpc`, `FirebaseFirestoreInternal`, `grpc`) report that their downloaded ZIP already exists under DerivedData. Ordinary application builds remain successful.

A build alone does not count as simulator or iPhone behavioral acceptance. Camera capture, crop confirmation, all editing gestures, force-relaunch restoration, and the three-theme screenshot set remain explicit manual acceptance items.

## iPhone feedback and fixes

| Report | Cause and change | Device retest |
| --- | --- | --- |
| Photo appeared to orbit during rotation, with scaling handles changing size | The previous corner-anchored scale displaced the photo center and the drag reported locations in the transformed control hierarchy. The photo now scales symmetrically and both gestures measure in a stationary coordinate space. The border follows the image, while the square and circle retain fixed sizes and have 44-point drag targets. The resize uses the drag projected onto the rotated diagonal with a 1.1 response multiplier. | At default zoom and after resizing, rotate the selected photo and check that its center stays put. Check that both handles keep their size and that a small outward drag changes the photo size. |
| Select, Insert, and Draw looked inconsistent | Shared all three buttons’ inactive palette and inverted foreground and background for the current mode. Insert stays active while a text, shape, or sticker tool is in use. | Switch among Select, Draw, and each Insert tool. Verify the active appearance follows the current mode. |
| Brush resize was hard to find or grab | Saved ink already supported resizing, but selection used nearly the entire board and the corner target was small. Select now fits the box to PencilKit’s actual stroke bounds and uses a larger drag target with resize projected onto the transformed diagonal. | Draw a short mark, switch to Select, tap your mark, and drag its lower-right square. Confirm that the mark and its box resize together. |

The combined fixes passed an Xcode simulator build. The updated touch behavior still needs physical iPhone verification.

### Follow-up iPhone feedback

- **Left scroll handle missing.** The prior rail overlaid the content and targeted photo indices, so it could not scroll within a one-photo journal. The rail now has a dedicated 44-point gutter and scrubs the measured content height from top to bottom. On iPhone, verify both endpoints with one long photo section, then repeat after more members join.
- **One shared journal that grows.** Joining appends a photo to the existing journal record without changing earlier photo IDs or layout indices. Members can decorate earlier areas, and an author can select their own marks in those areas. Each mark remains stored with its photo section and author. Retest with two local accounts by adding a mark from B near A’s photo and verifying that A can see it while B alone can edit it.
- **Framed and signed photos.** The photo now has a thin white frame and a slightly deeper name strip below the image. The frame and caption follow scale and rotation; the image center stays fixed and the blue controls enclose the entire card. Retest by rotating and resizing while comparing the image center to nearby marks. Check that the photo cannot be dragged and that both handles retain their size.

The follow-up passed an Xcode simulator build. The on-device checks above remain open.

### Back swipe during journal editing

A rightward drag could start the navigation controller’s interactive return to the previous screen. Editable journals now suspend both the edge and content back-swipe recognizers while visible and restore their prior settings when editing ends or the journal closes. The navigation bar’s Back button remains available.

Simulator build passed. On iPhone, open an editable journal, move a sticker sideways near the left edge, and drag the photo’s resize handle rightward. Verify the journal stays open, the edits respond, and tapping Back still exits. Then verify swipe-to-go-back on a regular nonediting screen.

### Full-paper drawing and sticker placement

The iPhone screenshot showed ink stopping at the active photo section’s square. Both the drawing surface and insertion gestures were attached to a selected photo, and saved ink was rendered into a square. The tools now use a single full-width surface matching the height of the journal paper. New annotations use page coordinates normalized by paper width, so extending the journal downward does not stretch earlier marks. Existing marks still render using their original photo-relative coordinates.

The simulator build passed. On iPhone, draw one continuous stroke across two photo sections and their gap, place a sticker in a side margin and in the gap, then close and reopen the journal to check that both persist. Finally, append a photo and confirm the earlier marks stay at their original positions.

### Text formatting, sticker selection, and creator canvas

Xcode simulator compilation passed. Interactive iPhone checks remain open.

- Immediately after publishing, while the creator is still the only member, draw across the photo edge and into the margins and bottom of the visible paper. Place a sticker and text box outside the photo area. Repeat after the first join and compare the editable area.
- Insert one Paper note and one Tape note. Verify the opaque paper and translucent torn-ended tape are distinct, then change font, size, bold, italics, underline, text color and fill. Use Select → Format on an owned note and reopen the journal to check persistence. Check that another member cannot format it.
- Insert a shape with a custom fill, then select the shape and change its fill again. Select an elongated sticker, check that its blue box follows the fitted image, and drag the resize and rotation handles. Pinch and turn together, then reopen the journal and verify both values persist.

### Photo stacking order

Simulator compilation passed. On iPhone, place two overlapping decorations on a photo, select the photo as its owner, and move it forward twice and back twice. Check that each press moves one layer and that the photo’s center, scale, and angle remain fixed. Cover the photo completely and reselect it with the photo icon on the Select toolbar. Close and reopen the journal to check paint-order persistence, and verify that a second member cannot reorder the first member’s photo.

### 2026-12-04 follow-up — Full sticker packs and expanded shapes

The iPhone 17 simulator build and a compiled-catalog check found every picker asset (38 Daily Notebook, 31 Playful Doodle, 12 Botanical Scrapbook). This supersedes the four-entry-per-theme limitation in the earlier R2-01 record. On iPhone, switch among all three packs in one journal; place a sticker from each pack and add and recolor each new shape. Close and reopen to check saved stickers and shape types, and open a journal with older rectangular marks to check compatibility.
