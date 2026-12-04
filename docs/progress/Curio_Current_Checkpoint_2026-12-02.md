# Curio current checkpoint — 2026-12-02

Historical snapshot at the revision named below. For subsequent implementation, tests and pending work see [version history](../../VERSION_HISTORY.md).
Scope: ONLY Joyful-coder-x/Curio_2026_swift_moblie. Curio is a photo-invitation/shared-journal app, not an Android vocabulary migration. No other repository is to be changed or deleted by this task.

## Evidence baseline
Reviewed main at 6e4ca647cd1fed7e017fa470209c8b8e7f3ad585. This checkpoint's documentation commit will be a descendant; the SHA identifies the code reviewed.
Native source: prototype/round1/cuiro round1/cuiro round1/.
Authoritative round-one requirements: prototype/round1/START_HERE.md and README.md. Older concept proposals are historical.
Method: GitHub source/document inspection. No Xcode, simulator, camera, Firebase or stress tests were executed in this review. Existing screenshots are historical evidence, not new test results.

## Record reconciliation
- Root AI dialogue is the canonical instruction record. The nested AI dialogue and Progress Dialogue contain additional Xcode-session history; retain them and link to this checkpoint rather than erasing history.
- Progress Dialogue's opening “Updated November 19” and audit “working” claims describe historical checks. December 1 crop fixes postdate those summaries.
- December 1 records report build/diagnostic success and simulator library → crop → preview success. Physical camera was explicitly unverified.
- Root README correctly identifies an in-memory prototype and incomplete backend. It must not be interpreted as cross-device acceptance.
- Historical audit still lists an Inbox divider issue: ContentView.swift still uses a Divider overlay. Retest orientation; do not mark fixed.
- CurioStore.timeline merges entries, but ThreadView still renders PhotoStrip and ConversationView separately. A helper's existence is not evidence the requested interleaved timeline is displayed.
- Root round-one instructions describe delivery Inbox references for public/private distribution; current native Inbox is contributor activity only. Reconcile these distinct concepts before choosing the backend schema; see questionnaire F04.
- Existing dialogue entries have some out-of-order historical dates. Preserve originals and append corrections/current checkpoints with explicit dates; do not fabricate missing conversations.

## Current implementation matrix
| Area | Source evidence | Honest status / next gate |
| --- | --- | --- |
| Discover/Inbox/Mine navigation, A–J fixtures | ContentView.swift, CurioStore.swift | Implemented locally; fresh simulator regression pending |
| Following filter/list | fixed followingByUser and feed filter | Read-only fixture relationships; mutation/persistence absent |
| Publish/join/chat | local CurioStore mutations | Local only; publish lacks store-level nonblank/daily-limit validation; chat trims empty input |
| Capacity/expiry | join guards, photos.count >=9, Date-based expiry | Local guards; no concurrent-server proof; automatic deadline route refresh needs testing |
| Private access | isPrivate flag; Discover lacks private authorization filter | Presentation only; known privacy gap, never claim secure |
| Crop/review | SquareCropView.swift, ThreadViews.swift | Item-driven crop and delayed camera-sheet handoff present; historical simulator pass, real camera pending |
| Accidental submit | 400ms submit-arming Task | Present, not a general duplicate-operation guarantee; rapid actions/stale Task need tests |
| Journal | JournalView.swift, PolaroidComponents.swift | Centering/empty-slot implementations; fresh A/B and visitor checks pending |
| Actual photos | imageData vs symbolic fixtures | User-selected images supported; default fixtures are symbols, not proof of real-image layout |
| Process lifetime | in-memory threads/messages/users | Relaunch durability absent by design in demo; do not claim local/cloud persistence |
| Firebase | packages/config/rules/functions starters | No end-to-end native Firebase repository |
| Backend starters | publishThread/joinThread/sendMessage | Not deployment-ready: demo asset fallback, missing upload ownership validation, daily limit, private authorization, grants and distribution; requires separate backend tests |
| Automated native tests | no test files/targets visible in source tree | Test plan provided; implementation/execution still required |

## What must happen before database/style work
1. Establish a clean Xcode build and focused current simulator regression; record tested commit and environment.
2. Resolve product contracts that affect storage (Inbox meaning, privacy grants, identity, uploads and deadlines).
3. Keep demo mode explicit and introduce repository/service boundaries so style does not dictate persistence.
Style exploration can run alongside these tasks. Do not wait for a full backend to compare static visual directions.

## Current round-one success contract
Creator + up to eight contributors; ten-minute test duration (normal product twelve hours); one contribution/person/thread; accepted photos immutable; nine stops joins but not member chat before deadline; expiry blocks new joins/messages and retains member-only history; own photo centered at cell 5, visitor uses creator; viewing/following/contributing are separate rights.
These remain requirements, not a list of verified achievements.

## Next documents
- [AI/simulator tests](../testing/Curio_AI_NonDatabase_Test_List.md)
- [Owner iPhone tests](../testing/Curio_User_iPhone_Test_List.md)
- [Design/Firebase questions](../plans/Curio_Next_Decisions_Questionnaire.md)

## Completion reporting
Use NOT RUN / PASS / FAIL / BLOCKED / KNOWN GAP. For every PASS attach command or action, tested commit, environment and result. Never use documentation presence as evidence of execution.
