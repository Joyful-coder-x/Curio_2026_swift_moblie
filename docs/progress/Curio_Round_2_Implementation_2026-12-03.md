# Curio Round 2 implementation checkpoint — 2026-12-03

The opening sections describe the December 3 build. See [main today](../../README.md#how-a-shared-journal-works-on-main) and the dated updates below for subsequent behavior.

## Delivered in Swift

- The existing Round One app remains the entry shell; opening a member thread from Home now enters a continuous collaborative journal.
- The creator path is photo/crop, prompt, one of three themes, custom paper color and pattern, one of five layouts, audience, then a separate final publish action.
- Daily Notebook, Playful Doodle and Botanical Scrapbook are represented by a versioned offline appearance model. Theme changes preserve explicit paper and pattern overrides.
- The appearance editor exposes separate Paper color and Pattern color controls; pattern color is available for line, dot, grid and diagonal backgrounds and persists with the thread.
- Accepted photos append in acceptance order. The stored layout seed keeps nontrivial placements deterministic after relaunch.
- Members can finger-draw with PencilKit, add solid squares/rectangles, place theme stickers, and finalize notes in Paper, Tape or Label styles.
- A contributor can transform only marks bearing that account's author ID. Photo rotation is available only to the photo owner. Expired journals are read-only.
- Object editing now follows the Google Slides mobile model: Select, `+ Insert`, and Draw are primary actions; Insert groups Text box, Shape and Sticker; tapping one owned object exposes a blue selection treatment plus fill color, send-to-back, bring-to-front and delete actions. Drag moves, pinch resizes and two-finger rotation rotates the selected object.
- While a journal is editable, ordinary vertical page dragging is disabled so it cannot steal square/rectangle/sticker creation gestures. A dedicated left-side scroll rail scrubs the measured content height using a dedicated gutter; it also supports VoiceOver adjustable actions.
- A selected owned object now shows a fitted blue Slides-style boundary, four corner handles and a connected top rotation handle. Dragging the object moves it, dragging the lower-right corner resizes it, and dragging the top circle rotates it; transforms persist with the same object ID.
- Photos have a thin white frame and a deeper contributor-name strip. An owner's photo behaves like a location-locked object: its blue corner and rotation handles change scale and angle, but its center cannot be dragged away; both properties persist locally and remain owner-only.
- Inserted objects resize from the opposite corner; photos resize about their fixed center. Rotation for photos and inserted objects uses the object's visual center rather than the full artboard center.
- Threads, photos, appearance snapshots, drawing data, stickers, notes, shapes and transforms persist in local Application Support files using atomic writes.

- Editable journals suspend back-swipe navigation; the explicit Back button remains available. New ink, shapes and stickers use full-paper coordinates, including margins and gaps. Existing photo-relative marks remain readable. See the [follow-up acceptance record](../testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md) for the reported simulator builds and pending iPhone retests.

## Verified

- Xcode build succeeds for iPhone 17 Simulator.
- Simulator installation and launch succeed.
- Connected `Joyce’s iPhone14` is an eligible destination; the project builds and launches there using existing signing.
- `JournalArt.swift` reports no live compiler diagnostics.

## Still requiring hands-on acceptance

- Complete the Home → New → photo/crop → prompt → appearance → publish flow by tapping in the simulator.
- Capture the three requested native theme screenshots. The three SwiftUI previews are present, but Canvas is blocked by stale/duplicate Firebase binary ZIP artifacts in DerivedData.
- Exercise camera capture, drawing, drag/pinch/rotate, note styles, account switching, join ordering and force-quit/relaunch on the physical iPhone.
- Confirm persistence visually after force quit. Source and builds cover the save path, not this behavioral check.
- Convert/import the entire 38-item and 31-item SVG packs as native image sets if every supplied illustration must be selectable; the current implementation uses botanical assets and visible SF Symbol fallbacks.
- Firebase cross-device synchronization remains outside this local Round 2 work order; the new journal model is local-device persistence only.

## Known tooling problem

Normal builds work, but Xcode Preview reports package-resolution errors because existing Firebase binary archives collide with repeated downloads under DerivedData. This prevented honest delivery of newly rendered theme screenshots in this run.

## 2026-12-11 — Nine segment journal rail

Round 2.17 supersedes the fixed 220-point rail. The editor maps the observed offset to the brown portion of a nine-part track. Adding photos changes the scale without issuing a scroll-to-top command. Dragging from a locked gray segment is ignored. The existing toolbar, artwork colors and read-only scrolling remain in place. Actions, profile surfaces, secondary labels and outgoing bubbles now use warm tones.

Passed simulator and unsigned iOS builds and `sh scripts/check-journal-rail.sh` for four heights, counts 0–10, endpoints and offset conversion. These checks cover the math only. On two devices, pause at photo three, join from the other phone, verify the same photo stays in place and the fourth segment unlocks, then drag to the new end. Repeat with nine photos, both layouts, expanded tools and VoiceOver. Device acceptance remains open.

## 2026-12-11 — Rail installation test

Tested [Round 2.17 source](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/039fdcf) with Xcode 27.0. No app code changes in this run.

| Check | Observed result |
|---|---|
| Signed iOS build and physical iPhone 17 | Passed. Xcode built the app, devicectl installed and launched it, and two process checks showed the same running instance. |
| iOS 27 iPhone 18 Pro Max simulator | Local demo launched with `-CurioLocalDemo` and remained running at recheck. |
| `sh scripts/check-journal-rail.sh` | Passed. Tested the production Swift scale and grab logic for 81 thumb touches, 24 locked starts and 24 simulated growth cases, plus the previous four-height boundary tests. |
| Visual and interaction checks | Blocked. Simulator UI was unavailable, both screenshot requests stalled and the separate iPhone 17 simulator installation stalled. Stopped those requests. |

Process checks establish launch only. The growth checks supply the previous offset to the new scale. They cannot prove SwiftUI preserves it on a live update. The two-device join, touch, toolbar, color and VoiceOver checks above remain open.

## 2026-12-11 — Photo edge rail endpoint

The owner's phone screenshot showed both captions above the shelf while the thumb sat between segments one and two. The earlier scale tests did not validate how the editor selected its endpoint. Round 2.17 now uses the lowest measured print edge once the last photo is laid out. Both drag and feedback use that endpoint. A fully fitting page shows all unlocked progress.

Passed simulator and signed iOS builds and `sh scripts/check-journal-rail.sh`. In a synthetic 700-point viewport with a card ending at 740 and paper ending at 780, offset 40 now gives 100% of two segments instead of 50%. These numbers illustrate the regression, not measurements from the screenshot. Pending on-device check after installation: reveal both captions, confirm the thumb reaches segment two, drag back to the title, expand the shelf and repeat. Check rotated cards, two columns and a new join.

## 2026-12-11 — Nine member edit stress test

Round 2.17, [source a7c73c4](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/a7c73c4). Three complete runs passed on PostgreSQL 17.12. Each used a fresh socket-only local cluster, all four repository migrations, synthetic Auth identities, minimal Storage tables and nine journal members. The harness calls public.curio_phone_edit and public.curio_journal_interior as authenticated users. Each wave releases nine workers together using separate psql connections. The journal row lock serializes writes. Scheduling does not guarantee every transaction overlaps.

| Scenario per run | Result in all three runs |
|---|---|
| Nine authors each save their own note on the same photo 30 times | All 270 saves accepted. All nine readers agreed on contents, revisions and order. Wave totals were 2.02, 2.09 and 2.01 seconds including process startup. |
| Eight writers and one reader across ten waves | All 80 saves accepted. Each sampled payload matched its revision. Readers converged at revision 40 for those eight notes. |
| Nine attempts to change another author's note and one nonmember attempt | All denied. Contents unchanged. |
| Nine sessions editing one note as its owner from the same revision | One accepted and eight revision conflicts. The stored text matched the winner. |
| Three deletes, three moves forward and three moves backward | All nine readers saw the same six remaining notes and order. A stale save could not restore a deletion. |
| Nine same-owner delete/save contenders | One operation committed in each run. Delete won once and save won twice. Readers agreed on the outcome. |

The 1,050 independent saves exclude the preliminary run, collision tests and layer operations. No hosted traffic or app changes. This checks database behavior with small text payloads. It does not measure phone latency, drawing throughput, HTTP, real Auth, Storage or the deployed schema. CurioStore sleeps three seconds between refreshes and skips applying some updates while edits are pending. Test continuous drawing, delayed refresh, offline recovery and actual alerts on multiple devices next.

Reproduce with `python3 supabase/tests/journal_stress.py /path/to/postgres/bin` from the repository root. The directory must contain initdb, pg_ctl and psql. Run as a non-root user.

### 2026-12-11 — Next step for returning to Curio

**Open issue.** After switching apps and returning to Curio, users can spend two to three seconds on “Loading your journals…” even when their previous screen is still in memory. Curio waits for the profile, feed and every member journal’s interior, including saved journals.

**Next step.** Test restoring the previous screen immediately while checking for updates in the background. Prioritize visible journals and keep each complete cover visible until its replacement is ready. Recheck access and deadlines before accepting edits.

**How to verify.** On an iPhone, switch apps and return to the same journal. Check that the scroll position survives, a new contribution appears without a partial cover, and a journal that closed while away is read-only. Measure time to first interaction separately from time to fresh content. Test a cold launch separately.

In one [Mac request comparison](../../VERSION_HISTORY.md#2026-12-11--measure-return-to-app-loading), sequential requests took 3.037 seconds and concurrent requests took 1.157 seconds. Both measurements excluded image downloads and screen rendering. On-device verification is pending.

## 2026-12-11 — Visible rail endpoint

The owner supplied two screenshots showing an early stop with two and three photos. The installed 1.0 (1) metadata cannot distinguish source revisions, so the screenshots cannot establish which fix was installed. The previous endpoint inferred available height from insets. The new calculation compares the lowest measured card edge and shelf top in global coordinates and adds the remaining distance to the current offset. It retains a range fallback while layout is pending.

The Swift rail script passed for both counts with the edge above, touching and below the shelf. An isolated signed iPhone build used CURRENT_PROJECT_VERSION=21702 and omitted concurrent uncommitted work. The owner requested keeping the installed app. No device installation or visual retest. On a later test build compare both layouts, shelf expansion, drag back to the title and live joins.

## 2026-12-11 — Install build 21703

The owner lifted the installation hold. Signed build 21703 included [5f9fb85](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/5f9fb85) with the rail correction and updated home, plus the local ContentView.swift New Journal button styling (blob 7dab138). Xcode build, installation and launch passed. devicectl reported 1.0 (21703) and the running process matched the installed container. The build number was supplied at build time. Rail calculation tests passed. The two- and three-photo visual checks on the phone remain open.

## 2026-12-11 — Journal opening date and status

### What changed during this test session

| Build | Problem | Result and evidence |
| --- | --- | --- |
| 21704 | Photos could only go to the top or bottom of a shared page. | [Back and Forward](../../VERSION_HISTORY.md#2026-12-11--step-through-journal-layers) now move one visible layer at a time. The photo center stays fixed. Local ordering and persistence checks passed. Live two-phone behavior remains open. |
| 21706 | Testers had to sign out before choosing another persona. | [Switch Account](../../VERSION_HISTORY.md#2026-12-11--switch-tester-accounts) lists tester1 through tester10 in Debug. First use requires manual sign-in. Mock switches passed. Live switching remains open. |
| 21707 | The theme label preceded the question and the photo count gave no date or deadline status. | The question leads the page. The byline shows the creator, local opening date and minutes left or Ended. Invitation cards keep their participation counts. |

### Header behavior and verification

The owner’s December 11 decision supersedes the theme-first interior header. Publishing assigns the same timestamp to the journal and its founding photo. The app uses the creator’s contribution time even when another person joins the next day. For a missing creator photo, the fallback uses the one-hour window. The countdown rounds up while active and changes to Ended at the deadline. The header reserves room for a two-digit countdown to avoid shifting the first photo when the status shortens. Existing theme artwork and title color editing remain available.

![Simulator samples showing 42 min left and Ended](images/journal-header-21707.png)

The preview shows two separate states rendered with sample data at 318 pt content width. Swift checks passed across midnight, for the fallback, minute boundaries and expiry. Rail and layer regressions passed. Signed device and simulator builds succeeded. The connected iPhone installed and launched 1.0 (21707). Watching a live journal expire on the physical phone remains open.

[Dialogue](../ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--journal-opening-date-and-status) · [Sources](../../SOURCES.md#2026-12-11--journal-opening-date-and-status) · [Version](../../VERSION_HISTORY.md#2026-12-11--journal-opening-date-and-status)

## 2026-12-11 — Active deadline colors

The December 9 horizontal row used fixed cream paper, even as its timer counted down. Build 21708 restores the December 4 rule. Each Active card follows its own deadline from cream to pencil brown. The question and timer switch to white near the dark end. The activity dot and thin border keep their existing meaning and color.

![Simulator cards at one hour, thirty minutes and thirty-five seconds](images/active-deadline-21708.png)

The three simulator fixtures show the same prompt at different deadlines. The last reproduces the reported 0:35. The signed iPhone build installed and launched. A continuous live run on the phone remains unverified.
