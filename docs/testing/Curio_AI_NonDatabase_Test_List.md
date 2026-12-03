# Curio — AI and simulator acceptance / stress tests
Baseline: 6e4ca647cd1fed7e017fa470209c8b8e7f3ad585. Scope: native Round One LOCAL client only.
The checklist was initially NOT RUN. Recorded partial runs are linked below; unexecuted items remain BLOCKED rather than being inferred as passing. Real camera/physical-phone assessment belongs in the companion owner list.
EXCLUDED: database queries, Firestore/Storage/rules load, cloud concurrency, remote permissions, Firebase/network stress. Local tests do not establish those properties.

## Recorded runs
- [2026-12-02 — Xcode build, launch and source-risk pass](results/2026-12-02/Curio_AI_Test_Results.md): A01 passed; source-backed gaps and environment-blocked cases are recorded individually. This is a partial run, not suite completion.

## Test-first procedure
1. Record Xcode/SDK/device/commit. Inspect project scheme and add a native XCTest target if absent.
2. Define expected results below; add deterministic fixtures and a controllable clock/RNG where necessary before implementation. Keep production defaults unchanged.
3. Run failing behavioral tests, then fix client code. For layout/presentation write the simulator steps first and capture before/after when editing.
4. Use fakes only. Never point stress runs at Firebase. Label runs LOCAL.
5. Save exact commands, result bundles/logs and representative screenshots under docs/testing/results/<date>/; link from the progress record. Use XCUITest for flows, XCTest for model/image logic, Instruments/performance measures for memory/time.
6. A failed test that reflects a planned feature is KNOWN GAP, not a reason to silently redefine the product.

## Core and edge cases
| ID | Given / action | Expected / verification |
| --- | --- | --- |
| A01 | Clean checkout, resolve packages, build active iOS target | Build success; note scheme/destination/SDK; no cloud credentials needed in explicit demo |
| A02 | A–J account switching, each with path and filters set | Valid selected identity, cleared navigation; no previous user's chat/draft flashes; inspect filter and draft lifetime |
| A03 | Discover Random/Following, expired/full/unknown-author fixtures | Only appropriate local eligible items; Following matches fixtures; privacy is separately KNOWN GAP |
| A04 | Mine All/Created/Joined, Active/Saved incl no results | Correct disjoint role and time grouping, no duplicates, useful empty state |
| A05 | 1/2/3/4/5/8/9 photos, each surface | 1-up/2x2/3x3 thresholds correct; stable live placeholders; archive nine slots and blank unused cells |
| A06 | A/B/visitor journal cover | Contributor's own photo cell 5, visitor creator at cell 5, remaining accepted order; no drop/duplicate |
| A07 | Contributor vs visitor in thread/journal; switch account while open | Chat hidden from unjoined local viewer, retained pre-join history visible to members; never claim server privacy |
| A08 | Mixed photo/message timestamps incl equal time | Intended chronological entries and stable tie-break order; CURRENT GAP: actual screen separates strips/chat |
| A09 | Inbox activity only before vs after own contribution | Current implementation filter behaves predictably; product meaning unresolved—do not enforce new Inbox semantics until F04 resolved |
| A10 | Missing thread ID, stale card, full thread, just-expired route | Graceful current state/unavailable feedback; no crash/blank screen; existing member full-thread chat remains until expiry |
| A11 | Clock expiry at -1 ms / exact boundary / +1 ms, screen stays open | Deadline actions rejected; visible state refreshes without user needing incidental navigation; no negative countdown |
| A12 | Join same account twice; creator joins own thread; eight/nine photos | At most one local contribution/account, cap nine, no phantom member |
| A13 | Publish whitespace, 140/141 characters, emoji/combining text, multiline | Blank rejected; UI/model agree on character count; long text policy explicit; no focus reset during continuous typing |
| A14 | Chat whitespace, emoji, very long input, rapid Send | Empty ignored; configured length policy explicit (starter backend uses 1000); retain text on rejected local send; no hidden loss |
| A15 | Confirm photo then tap lower edge repeatedly at 0/100/399/400/500ms | Must require intentional final publish/join action; no tap-through or duplicate thread |
| A16 | Retake/back/dismiss while 400ms arming Task pending; reenter form | Stale Task cannot arm another draft; draft identity stable; no submission from obsolete screen |
| A17 | Pick image A then B rapidly, cancel picker/load/crop | Latest intended selection wins, no stale A overwrite; previous confirmed preview preserved on cancel/error |
| A18 | Dismiss form during load or crop generation | No late presentation, crash, retained large-image task or unexpected navigation |
| A19 | Library → crop → save/cancel loop | No black screen, correct preview, controls remain accessible; regress Dec 1 fix |
| A20 | Corrupt data, unsupported image, tiny image, panoramic/tall, EXIF rotations/mirroring | Explicit error/recovery or correct oriented crop; no force-unwrap crash |
| A21 | Crop 1x/6x and extreme diagonal drag/pinch; continuous gesture beyond limits | Effective zoom bounded, no blank edges; visual preview matches output pixels. Inspect transient gestureScale, not only onEnded clamp |
| A22 | Crop test grid/checkerboard with labeled corners | JPEG decodes to 1200x1200, correct selected region/orientation; quantify preview/output tolerance |
| A23 | Imported full-size photo on Home/Inbox/Thread/Journal | Clips within intended tile; no covering prompt/navigation/neighbors |
| A24 | Narrow/wide Simulator, largest text, dark/light, keyboard, Reduce Motion | Main action reachable, no destructive overlap; labels not meaninglessly truncated; contrast/VoiceOver audit |
| A25 | Inbox separator and timeline bubbles | No vertical center stripe; own/other message alignment and time context readable; record unresolved earlier issue |
| A26 | Restart app/reset fixtures | Current in-memory reset is honestly documented; reset deliberate; no claim that cloud/user content is saved |
| A27 | No camera on Simulator | Button disabled with explanation; library/sample path works, no invalid UIImagePickerController camera presentation |

## Bounded LOCAL stress suite
Run each after basic correctness. Fixture changes/test hooks must not become visible release behavior. Record baseline and after-run memory/latency rather than inventing universal performance guarantees.

| ID | Workload | Pass condition |
| --- | --- | --- |
| S01 | 100 create/review/back/join navigation cycles | No crash, black presentation, stuck overlay, duplicate route or unbounded growth |
| S02 | 100 crop select/save/cancel cycles with realistic photos | No retained abandoned image buffers; memory settles after release; no escalating delay |
| S03 | 12–48MP image fixtures, one at a time, 10 cycles; use downsampling if needed | UI responsive enough to cancel; no OOM; bounded peak memory measured, no repeated orientation decoding each frame |
| S04 | 1000 LOCAL thread summaries and 5000 LOCAL messages using lazy views | Correct ordering/filter counts; no hangs; instrument scroll/frame behavior and record regressions against 25-thread baseline |
| S05 | 100 rapid account/filter changes with an open local route | No cross-user UI state, crash or stale draft publication |
| S06 | 50 rapid taps on join/publish/send/confirm | At most one effect per logical action; legitimate separate sends remain separate |
| S07 | 1000 deterministic model action sequences across 10 fake users | Counts <=9, unique contributors, valid IDs/routes, no accepted writes after clock deadline |
| S08 | Background/foreground Simulator during crop/form/thread, 20 cycles | Safe presentation and current expiry on return; no overlapping sheet/cover |
| S09 | Many invalid/empty/long prompts and missing IDs | Graceful rejection, no crash; model guards independent of button disabling |

Provisional local performance investigation thresholds: on the recorded simulator, flag continuous UI stalls >1 second and sustained post-cycle memory increase >20% over warmed-up baseline. These are triage triggers, not device-wide guarantees; document fixture byte sizes and distinguish decoded-image caches from leaks. Owner perception and real-phone pressure remain separate checks.

## Known source risks to target
CurioStore.publish does not itself validate nonblank prompt or daily quota. isPrivate is not used to authorize Discover. Following is immutable fixture data. Expiry reads Date() with no observed timer-driven refresh. timeline(for:) is not the rendered mixed feed. Crop normalization occurs in constrainedOffset and may repeat during gestures. Async image-selection/arming tasks have no visible cancellation token. These are source-inspection risks; write reproductions before claiming runtime defects.

## Result template
Test ID | tested commit | fixture/seed/time | command/steps | expected | observed | PASS/FAIL/BLOCKED/KNOWN GAP | artifact | next fix.
Do not mark this suite complete merely because tests compile.
