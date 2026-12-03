# Curio AI test results — 2026-12-02

Scope: native Round One LOCAL client only. No Firebase calls were made. This is a partial evidence pass and does not mark the suite complete.

## Baseline and environment

- Tested commit at start: `6a32fafcf449ac3a2627eafb1f60e531e0252ccd`
- Xcode: 27.0 (`27A266a`)
- Simulator: iPhone 17, iOS 27.0 (`AC5E070C-3A79-4451-8A48-197705108A3D`)
- Scheme/target: active `cuiro round1` application target
- Build result: PASS, 1.189 seconds, no reported compiler errors
- Install/launch result: PASS, application installed and running
- Native XCTest/XCUITest target: absent
- Source search note: `rg` was unavailable; `find`/`sed` fallback was used.
- UI automation limitation: Device Interaction required a delegated subagent, while the active session prohibited spawning one without an explicit delegation request. No UI event was guessed or synthesized outside that contract.
- Model-runner limitation: Xcode `RunCodeSnippet` was blocked by Firebase binary-artifact cache conflicts. A standalone harness attempt was then blocked by the environment's Observation macro plug-in sandbox. These are BLOCKED probes, not app failures.
- Existing regression evidence consulted: `prototype/round1/cuiro round1/docs/progress/screenshots/2026-12-01-before-square-crop-save.png` and `2026-12-01-after-square-crop-save.png`.

## Exact commands/actions

1. Xcode `BuildProject(buildForTesting: true)`.
2. Xcode workspace device session targeting the iPhone 17 UUID above.
3. Xcode `DeviceInteractionInstallAndRun` with production scheme arguments unchanged.
4. Read-only inspection of `CurioStore.swift`, `ContentView.swift`, `ThreadViews.swift`, `SquareCropView.swift`, `PhotoCapture.swift`, `PolaroidComponents.swift`, and `JournalView.swift`.
5. Xcode in-target model probe attempted; blocked before execution by package artifact resolution.
6. Standalone local Swift model probe attempted with `/tmp` module cache; blocked before execution by macro plug-in sandboxing.

## Core results

| Test ID | Fixture / steps | Expected | Observed | Result | Artifact / next fix |
| --- | --- | --- | --- | --- | --- |
| A01 | Clean active target build, then install/launch | Build without cloud credentials | Build passed with zero reported errors; app installed and ran | PASS | Xcode BuildProject log path was ephemeral; add a native test target next |
| A02 | Inspect A–J switching with route and filters set | Clear identity-dependent navigation/state | `switchAccount` updates identity and clears `path`; it retains Discover/Mine filters; form draft is view-local but no automated cross-user flow ran | BLOCKED | Add XCUITest and decide whether filters should reset |
| A03 | Inspect Random/Following and private fixtures | Eligible filter and correct following; privacy separate | Expired/full filtering and following creator filtering exist; `isPrivate` is not used by Discover | KNOWN GAP | Add explicit local visibility policy after backend contract is decided |
| A04 | Inspect Mine All/Created/Joined and Active/Saved | Disjoint role/time groups and empty state | Source predicates are mutually exclusive by creator and expiry; UI has “Nothing here yet”; runtime matrix not executed | BLOCKED | Add deterministic store tests and Mine UI matrix |
| A05 | Inspect 1/2/3/4/5/8/9 collage thresholds | 1-up, 2×2, 3×3; archive blank cells | `ThreadCollage` uses 1 for one, 2 for 2–4, 3 for 5+ or archived; stable color placeholders and archived blank paper exist | BLOCKED | Verify every surface by snapshot/XCUITest |
| A06 | Inspect A/B/visitor journal arrangement | Viewer/creator photo at cell 5 without loss | Both polaroid and journal code select current contributor, else creator, remove it, then insert at index 4 | PASS | Source-deterministic arrangement; add model extraction/unit test |
| A07 | Inspect member/visitor thread and journal gates | Hide chat from visitor; members retain history | Thread and journal gate conversation on photo membership; all stored messages are shown to members, including earlier ones | PASS | Source-backed; server privacy remains unproven |
| A08 | Inspect mixed timeline and rendered thread | Chronological stable mixed feed | `timeline(for:)` combines/sorts by date without explicit equal-time tie-break; actual screen renders photo strip then message-only conversation | KNOWN GAP | Implement stable mixed feed and tie-break key |
| A09 | Inspect Inbox activity predicate | Predictable after-contribution activity | Inbox requires membership and latest activity later than the user's first contribution; product meaning remains unresolved | KNOWN GAP | Resolve F04 before changing semantics |
| A10 | Inspect missing/stale/full/expired routes | Graceful unavailable/no crash | Missing thread/journal shows `ContentUnavailableView`; full member still sees thread/chat; open expired routes to journal | PASS | Source-backed; add route UI tests |
| A11 | Inspect expiry boundary and open screen | Reject at boundary, refresh visibly, no negative count | Mutations read `Date()` and reject expired actions, but no observable clock/timer refreshes an open screen | KNOWN GAP | Inject clock and schedule visible expiry refresh |
| A12 | Inspect duplicate/self/full join guards | Unique contributor, max nine | `join` rejects expired/full/already-member; creator is already a member through creator photo | PASS | Source-backed; add deterministic 8→9→10 unit tests |
| A13 | Inspect prompt UI/store boundaries | Blank rejected and 140 policy consistent | UI trims for enablement and clamps to 140; `publish` itself accepts blank or overlong input | KNOWN GAP | Add store validation and shared character policy |
| A14 | Inspect chat validation | Blank ignored, max 1000 explicit, rejected text retained | Store ignores blank messages but accepts over 1000 characters; composer clears after every send call | KNOWN GAP | Return send result, enforce 1000, clear only on success |
| A15 | Inspect confirm/final-submit guard | No tap-through or duplicate | Final action is disabled for 400 ms, but store publish has no idempotency guard; rapid UI taps not executed | BLOCKED | Add XCUITest rapid taps plus store idempotency |
| A16 | Inspect pending arming task lifecycle | Stale task cannot arm later draft | Unstructured 400 ms `Task` has no cancellation or draft-identity check | KNOWN GAP | Store/cancel task or compare captured draft ID |
| A17 | Inspect rapid picker selection/cancel | Latest selection wins | Photo load task has no selection identity/cancellation; a late earlier load can replace later intent | KNOWN GAP | Track request token and ignore stale completion |
| A18 | Inspect dismiss during load/crop | No late presentation/retained task | Photo load task is not cancelled on disappear and may set crop session after dismissal | KNOWN GAP | Cancel task on disappear and gate presentation by active draft |
| A19 | Review Dec 1 library→crop→save regression evidence; current UI run unavailable | No black screen and preview restored | Existing before/after screenshots document a passing save return after the Dec 1 fix; current build launched but interaction could not run | BLOCKED | Re-run current commit with explicit delegated UI session |
| A20 | Inspect corrupt/unsupported/orientation handling | Error/recovery, correct orientation, no crash | Invalid library data shows error; crop normalizes orientation; extreme fixtures were not executed | BLOCKED | Add image fixture unit tests |
| A21 | Inspect crop scale/offset gesture | Zoom 1…6, no blank edge | Committed scale clamps only on gesture end; transient `scale * gestureScale` is not bounded before rendering | KNOWN GAP | Clamp effective transient scale and test continuous gesture |
| A22 | Inspect square output implementation | 1200×1200 correct region | Renderer explicitly creates 1200×1200 JPEG; region/orientation tolerance was not pixel-tested | BLOCKED | Add labeled checkerboard fixture test |
| A23 | Inspect full-size image surfaces | Clip inside tiles | `PhotoTile` and collage images use `scaledToFill` plus clipping; no visual run on large fixture | BLOCKED | Add large-image UI/snapshot test |
| A24 | Narrow/wide, accessibility, appearance, keyboard, Reduce Motion | Reachable and adaptive | Not run because simulator UI events require explicit delegated testing | BLOCKED | Run device matrix and accessibility specialists |
| A25 | Inspect Inbox and conversation layout; implement sender-aware bubble and rebuild | No center stripe; own/right, other/left | Inbox divider remains bottom-only; current-user bubbles now use trailing alignment and sent color, other-user bubbles use leading alignment and received color, and both show sender/time context; Xcode diagnostics and full build pass | PASS | Source/build verified in the focused A25 fix; simulator screenshot confirmation still requires delegated UI interaction |
| A26 | Inspect reset implementation | Honest in-memory reset | Reset restores local fixtures, clears path, returns Discover, and explicitly labels sample restoration | PASS | Source-backed; restart persistence remains intentionally absent |
| A27 | Inspect simulator camera state | Disabled camera with explanation; alternatives work | Camera button disables when unavailable and explanatory library/sample text is present; current alternative paths were not re-driven | PASS | Source plus prior library/crop screenshot evidence |

## Stress results

| Test ID | Result | Observation / next action |
| --- | --- | --- |
| S01 | BLOCKED | No XCUITest target and UI-event delegation unavailable; 100 navigation cycles not run |
| S02 | BLOCKED | 100 crop cycles and memory settling require UI automation/Instruments |
| S03 | BLOCKED | No committed 12–48 MP fixture set or memory measurement run |
| S04 | BLOCKED | Current fixtures are ~25 threads; 1000/5000 lazy-view workload hook is absent |
| S05 | BLOCKED | Rapid account/filter UI changes not automated; source risk remains local view state |
| S06 | BLOCKED | Rapid-tap UI run unavailable; source lacks publish idempotency |
| S07 | BLOCKED | Deterministic model harness could not execute because of runner/macro environment failures |
| S08 | BLOCKED | Background/foreground device events require delegated UI interaction |
| S09 | BLOCKED | Invalid-input model harness could not execute; source inspection found missing store prompt/chat-length guards |

## Outcome

Updated after the focused A25 fix: 8 PASS, 0 FAIL, 10 KNOWN GAP, 9 BLOCKED across A01–A27; all nine stress cases remain BLOCKED. A25 now passes source/build verification. Store-boundary validation, cancellation, idempotency and the other listed known gaps were not changed by this focused fix.
