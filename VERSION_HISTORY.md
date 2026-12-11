# CURIO version history

Append one entry per AI change set under the root [working rules](AGENTS.md). Dates use America/New_York. Earlier rows are a backfill of material milestones, not an invented sequence of release numbers. Git retains the complete commit history. The [source register](SOURCES.md) also indexes external design iterations; the [project dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md) records requests.

| Date / revision | Change | Evidence and limits |
|---|---|---|
| Nov 2026 · Round One | Local photo-invitation prototype, original chat/grid and scenario accounts. | [Archived progress](<prototype/round1/cuiro round1/docs/ai-dialogue/Curio_Progress_Dialogue.md>). |
| Dec 3 · bffb6eb, 9691de4 | Round Two native journal, three themes, local persistence, independent paper and pattern controls. | [Native acceptance record](docs/testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md). |
| Dec 3 · 3cebf20 through 1796191 | External design studio v1/v2, four visual themes and paper assets. | [Design artifacts](SOURCES.md#version-and-dialogue-trail). Fourth theme is a browser study. |
| Dec 3 · a48d595 through 06102f5 | Object controls, selection handles, photo transforms, scroll gutter, white photo frames and contributor captions. | [Implementation and outstanding device checks](docs/progress/Curio_Round_2_Implementation_2026-12-03.md). |
| Dec 3 · 2ceb035 | Compiled source register and external prototype/graphic-mark history. | Repository documentation and relative links checked. |
| Dec 3 · 31de901 | Suspended interactive back swipes during editing. Explicit Back remains available. | Simulator build reported; near-edge gesture retest on iPhone pending. |
| Dec 3 · 7c00f00 | Extended ink, shapes and stickers across the paper, retaining legacy photo-relative marks. | Simulator build reported; cross-section stroke, margin placement and relaunch retests pending. |

### 2026-12-03 — Repository records audit

Reconciled README, AGENTS, owner decisions, checkpoints and historical dialogue entry points against main at 7c00f00. Introduced a single version ledger and linked per-change source use. Compared tracked rule and dialogue documents, commit history, Swift and recorded acceptance results; checked local Markdown targets. Documentation changes only. Manual layer reordering remains a product question. Cross-device enforcement and the latest iPhone gesture retests remain unverified. [References](SOURCES.md#reference-use-by-change) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--repository-records-audit).

### 2026-12-03 — Text formatting, sticker selection, and creator canvas

The native journal editor now uses distinct Paper and Tape backings and provides text-box font, size, bold, italic, underline, foreground and fill settings. Existing owned notes can be reformatted while the wording and backing type stay fixed. Shape selection displays its stored fill. Sticker bounds follow the fitted asset, controls retain their on-screen size during scaling, and combined gestures save one transform. The paper and its edit surface fill at least one viewport even before the first join; new text boxes use page coordinates. Xcode simulator compilation passed. Creator-before-join gestures, sticker handles, and format persistence still require interactive iPhone verification. [References](SOURCES.md#2026-12-03--text-formatting-sticker-selection-and-creator-canvas) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--separate-note-styles-and-refine-sticker-selection).

### 2026-12-03 — Check why only four stickers appear

Documentation-only source review. Confirmed four picker entries per theme and twelve bundled botanical assets, only four of which are exposed by the picker. The larger repository packs still need app integration. No runtime test was run. [References](SOURCES.md#2026-12-03--check-why-only-four-stickers-appear) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--check-why-only-four-stickers-appear).

### 2026-12-03 — Pencil Home silhouette study

External study of three graphite Home silhouettes. No native build or small-size test.

### 2026-12-03 — Photo layer controls and resize check

Added owner-only Move Back and Move Forward actions to the native journal. Photos and decorations share a paint order, and each photo move swaps one layer while leaving the photo’s position and transform intact. A toolbar shortcut selects the owner’s photo if another layer covers it. The order is saved locally. Xcode simulator compilation passed; visual stacking and persistence still need an iPhone retest. Source review confirmed that only the lower-right square handles photo resizing. [References](SOURCES.md#2026-12-03--photo-layer-controls-and-resize-check) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--add-photo-layer-controls).


### 2026-12-03 — CURIO pencil button family

Created a visual study with seven new controls plus a matching Home. Verified alpha ranges in all eight exported PNGs. iPhone rendering and interaction are untested.

### 2026-12-03 — Approved ochre pencil icons

Added eight original-color Xcode image sets and their [measured palette](docs/design/Curio_Ochre_Pencil_Icons.md). The PNGs were copied directly from the approved archive and decoded to check transparency. Screen integration and simulator rendering remain untested. [Sources](SOURCES.md#2026-12-03--approved-ochre-pencil-icons) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--approved-ochre-pencil-icons).

### 2026-12-03 — Supabase migration readiness

Documentation-only. Compared the native store and product rules and added the [migration and scale plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md). Source review and local link checks only. Account mapping, retention and access decisions, cloud setup, import, and cross-device acceptance remain open. [References](SOURCES.md#2026-12-03--supabase-migration-readiness) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--supabase-migration-readiness).

### 2026-12-03 — Apply the ochre pencil button system

Wired all eight approved PNGs into native controls and added a separate underline for selected navigation and journal tools. Recorded the app-shell design language in the [visual guide](docs/design/Curio_Visual_Guide.md#paper-inspired-ui-with-hand-drawn-pencil-iconography). The iPhone 17 simulator build, install, launch, and visual inspection of Home, Inbox, Mine, Settings, and Create New passed. The journal editor compiled; interactive preview of Select, Insert, and Draw and physical-device checks remain open. [References](SOURCES.md#2026-12-03--apply-the-ochre-pencil-button-system) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--define-the-hand-drawn-app-shell-design-language).

### 2026-12-03 — Supabase test personas, journal lifecycle, and scaling options

Documentation-only. Updated [owner decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) and [migration plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md) with the shared one-hour window, offline restriction, archive visibility, exports, contribution retention, test personas and scale tradeoffs. Checked the documentation diff and local link targets. No cloud setup, runtime tests or migration. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--supabase-test-personas-journal-lifecycle-and-scaling-options) · [Sources](SOURCES.md#2026-12-03--supabase-test-personas-journal-lifecycle-and-scaling-options).

### 2026-12-03 — Cover thumbnails, archive format, and index timing

Documentation-only. Updated [migration plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md) and [owner decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) for versioned member covers, deferred loading, per-element synchronization, the proposed PDF archive and initial versus future indexing and compute work. Checked documentation diffs and link targets; rendering, migration and runtime tests remain pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--cover-thumbnails-archive-format-and-index-timing) · [Sources](SOURCES.md#2026-12-03--cover-thumbnails-archive-format-and-index-timing).

### 2026-12-03 — Data modeling and Supabase skills

Documentation-only. Verified two upstream skill paths and inspected local skill availability. No installation or application changes. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--data-modeling-and-supabase-skills) · [Sources](SOURCES.md#2026-12-03--data-modeling-and-supabase-skills).

### 2026-12-03 — Install Supabase skills and define the data model

Documentation-only repository change. Added the [schema and query baseline](docs/backend/Curio_Supabase_Schema_2026-12-03.md) and linked the migration plan and Supabase dialogue history. Verified both skills were installed locally and reviewed links and design against owner decisions. SQL migrations, database tests, private invite policy and final archive format remain open. [References](SOURCES.md#2026-12-03--install-supabase-skills-and-define-the-data-model) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--install-supabase-skills-and-define-the-data-model).

### 2026-12-04 — Supabase deployment readiness

Documentation-only. Checked local tooling and migration inventory against the existing schema specification. Initial migration, local validation and hosted test target remain outstanding. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--supabase-deployment-readiness) · [Sources](SOURCES.md#2026-12-04--supabase-deployment-readiness).

### 2026-12-03 — Approved typography

Added four transparent title assets, Patrick Hand Regular and its license, the measured paper color and [implementation instructions](docs/design/Curio_Typography.md). Checked PNG alpha and font PostScript name. SwiftUI integration and simulator verification are pending. [Sources](SOURCES.md#2026-12-03--approved-typography) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--approved-typography).

### 2026-12-04 — Integrate the approved native typography

Applied the four approved title assets to the English standard-size headings. The shared Home tab shows Discover for its discovery feed and Home for its following feed. At accessibility sizes, headings become live text; the heading labels are localized in English, Simplified Chinese and Traditional Chinese. Registered the bundled Patrick Hand with `UIAppFonts`, applied relative Dynamic Type styles to app text, and used ivory `#FEF8EC` for the app shell. New notes default to Patrick Hand; existing saved formatting and theme canvases are preserved.

Built the iOS target and inspected screenshots on an iPhone 17 simulator for the four pages at default and maximum accessibility sizes. The initial pass found truncated Inbox summaries and a wrapped Mine filter; the accessibility layouts were adjusted and retested. A mixed-language input fixture visually showed both scripts and reported `UIFont registered: true`, Latin `PatrickHand-Regular` and Chinese fallback `PingFangSC-Regular`. Heading traits and localization were checked in source, with Simplified Chinese rendering confirmed in the simulator; spoken VoiceOver navigation and physical device verification remain open. The simulator launch fixture was excluded from production code. [References](SOURCES.md#2026-12-04--integrate-the-approved-native-typography) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--integrate-the-approved-native-typography).

### 2026-12-04 — First Supabase migration and local acceptance

Added the local Supabase config, pinned service lock, initial SQL migration and local acceptance runner. Verified clean replay on CLI 3.5.0 native runtime, concurrent ninth-seat acceptance with retry, one-hour join/edit cutoff and SQL/Storage visitor isolation. Hosted deployment awaits authentication and a confirmed test project. Swift integration, direct HTTP acceptance, verified upload orchestration, client edit/feed endpoints and rendering workers remain outstanding. [References](SOURCES.md#2026-12-04--first-supabase-migration-and-local-acceptance) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--first-supabase-migration-and-local-acceptance).

### 2026-12-04 — Where Curio data is stored

Documentation-only. Verified the Mac-local database directory, tracked backend files and Swift JSON persistence paths. Hosted deployment and app integration remain pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--where-curio-data-is-stored) · [Sources](SOURCES.md#2026-12-04--where-curio-data-is-stored).

### 2026-12-04 — Can multiple phones share a test journal?

Documentation-only. Confirmed the current Swift source uses on-device persistence. Shared testing requires a hosted test backend, Swift integration, and a distributed test build. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--can-multiple-phones-share-a-test-journal) · [Sources](SOURCES.md#2026-12-04--can-multiple-phones-share-a-test-journal).

### 2026-12-04 — Scope of hosted Supabase test deployment

Documentation-only. Reviewed the cloud rollout steps and remaining shared-phone work. Hosted deployment remains pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--scope-of-hosted-supabase-test-deployment) · [Sources](SOURCES.md#2026-12-04--scope-of-hosted-supabase-test-deployment).

### 2026-12-04 — Detailed Supabase test project setup

Documentation-only dialogue record. Verified official Dashboard settings and detailed the test project creation and deployment handoff. Hosted setup remains pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--detailed-supabase-test-project-setup) · [Sources](SOURCES.md#2026-12-04--detailed-supabase-test-project-setup).

### 2026-12-04 — Check hosted project and anonymous test sign-in

Documentation-only. Confirmed the hosted endpoint responds. Auth settings were reported by the owner and were not modified or independently tested; CLI deployment authorization and app integration remain outstanding. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--check-hosted-project-and-anonymous-test-sign-in) · [Sources](SOURCES.md#2026-12-04--check-hosted-project-and-anonymous-test-sign-in).

### 2026-12-04 — What the owner needs to do for Supabase deployment

Documentation-only dialogue entry clarifying the owner authorization step. Hosted deployment remains pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--what-the-owner-needs-to-do-for-supabase-deployment) · [Sources](SOURCES.md#2026-12-04--what-the-owner-needs-to-do-for-supabase-deployment).

### 2026-12-04 — Supabase deployment status check

Documentation-only. Rechecked local CLI authorization and confirmed hosted deployment remains pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--supabase-deployment-status-check) · [Sources](SOURCES.md#2026-12-04--supabase-deployment-status-check).

### 2026-12-04 — Deploy the first migration to the hosted test project

Applied migration 20261204050903 to the owner-designated hosted test project, using its default branch. Verified local and remote migration IDs match, nine Curio tables exist, the media bucket is private, authenticated users can execute the invitation RPC, and the unsigned role cannot execute the interior RPC. No seed data was applied. Hosted session and media end-to-end checks and iOS integration remain pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--deploy-the-first-migration-to-the-hosted-test-project) · [Sources](SOURCES.md#2026-12-04--deploy-the-first-migration-to-the-hosted-test-project).

### 2026-12-04 — Verify sticker availability on current main

Documentation-only. Local and fetched main at `6ffc5bb` each expose four choices per theme. The botanical theme exposes four of twelve bundled images; the other two themes use four SF Symbols each. Verification was by source and asset inspection. Full pack integration remains open. [References](SOURCES.md#2026-12-04--verify-sticker-availability-on-current-main) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--verify-sticker-availability-on-current-main).

### 2026-12-04 — Add all sticker packs and more shapes

The native picker opens the journal’s theme pack and can switch to the other packs. It exposes 38 Daily Notebook SVGs, 31 Playful Doodle SVGs, and 12 Botanical Scrapbook PNGs alongside the eight prior system-symbol options. Added circle, star, heart, triangle, and diamond to the existing square and rectangle menu. New shapes use the existing fill, selection, transforms, and local persistence; old blocks decode as rectangles. The iPhone 17 simulator build passed and the compiled asset catalog contained all 81 names referenced by the bundled picker catalog. Interactive placement and relaunch checks remain open. [References](SOURCES.md#2026-12-04--add-all-sticker-packs-and-more-shapes) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--add-all-sticker-packs-and-more-shapes).

### 2026-12-04 — Week 12 review

Reviewed app revision 98e0648 and added the [Week 12 report](docs/progress/Week12_CURIO.md). Review was by source and existing test evidence. No new Xcode build or physical-device test was performed. [Sources](SOURCES.md#2026-12-04--week-12-review) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--week-12-review).


### 2026-12-04 — Round 2 interaction-test baseline


For this round of interaction testing, a journal stays open for one hour from publication. Participants can join and decorate during that same window. The longer session gives testers time to respond to one another and revisit the page. The earlier 12-hour concept, 10-minute demo override and proposed split windows remain part of the design history. Supabase is the selected backend for this stage, replacing the earlier Firebase plan. The hosted test migration enforces one hour. At the reviewed revision the native demo still uses 600 seconds and local JSON; Swift integration and a two-phone test remain outstanding.

### Documented project checkpoints

**December 11 navigation.** See the [complete milestone and branch index](docs/progress/Curio_Repository_Inventory_2026-12-09.md#分支fork-和版本) for 1.0 through main 2.17 and the separate 2.18 preview. The initial table below is the December 4 backfill.

These round-based labels were assigned on December 4 to selected commits. The quoted Round 1 names are original commit subjects. The dotted labels are retrospective identifiers, not historical releases, Git tags, Xcode build numbers or a count of changes.

| Checkpoint | Git evidence | Milestone |
|---|---|---|
| 1.0 | [f2459eb](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/f2459eb) | Round 1, recorded as “round 1 v1” |
| 1.1 | [6f652a0](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/6f652a0) | Round 1, recorded as “v2” |
| 1.2 | [efff578](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/efff578) | Round 1, recorded as “v3” |
| 1.3 | [88d0738](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/88d0738) | Round 1, recorded as “v4” |
| 2.0 | [bffb6eb](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/bffb6eb) | Native collaborative journal |
| 2.1 | [a48d595](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/a48d595) | Journal object editing |
| 2.2 | [7c00f00](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/7c00f00) | Drawing and stickers across the page |
| 2.3 | [c08dcb7](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/c08dcb7) | Native handwritten titles and Patrick Hand typography |
| 2.4 | [6ffc5bb](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/6ffc5bb) | Hosted Supabase test migration documented |
| 2.5 | [98e0648](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/98e0648) | Expanded sticker packs and shapes |

**2.6 — current decision checkpoint (December 4).** One hour for interaction testing and Supabase as the backend. This is a documentation checkpoint following app checkpoint 2.5. No iOS build or runtime change in this entry. [Sources](SOURCES.md#2026-12-04--round-2-interaction-test-baseline) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--round-2-interaction-test-baseline).


### 2026-12-04 — Reusable AI project workflow

Round 2.6 documentation. Added the [reusable project workflow](docs/process/AI_Project_Workflow.md) and linked it from the README and lessons. Source review only. [Sources](SOURCES.md#2026-12-04--reusable-ai-project-workflow) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--reusable-ai-project-workflow).

### 2026-12-04 — Pull the latest workflow documentation

Round 2.6 documentation-only bookkeeping. Fast-forwarded local main to `382dd9c`, preserved the Xcode-generated UI-state modification, and reviewed the newly updated root instructions. No app source, build or runtime test changed. [Sources](SOURCES.md#2026-12-04--pull-the-latest-workflow-documentation) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--pull-the-latest-workflow-documentation).

### 2026-12-04 — Verify Supabase commits

Round 2.6 documentation-only. Verified the migration and deployment-record commits are in main; Xcode workspace UI state remains a local modification. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--verify-supabase-commits) · [Sources](SOURCES.md#2026-12-04--verify-supabase-commits).

### 2026-12-04 — Check whether main is current

Documentation-only under Round 2.6. Local and remote main matched at `a51f09c` before this entry and include the full sticker and shape update. The only local modification was Xcode’s per-user workspace state. [References](SOURCES.md#2026-12-04--check-whether-main-is-current) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--check-whether-main-is-current).

### 2026-12-04 — Distinguish iPhone integration from two-phone testing

Round 2.6 documentation-only. Confirmed the app still saves locally and requires cloud integration before the two-phone test. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--distinguish-iphone-integration-from-two-phone-testing) · [Sources](SOURCES.md#2026-12-04--distinguish-iphone-integration-from-two-phone-testing).

### 2026-12-04 — Connect the iPhone app to the Supabase test project

**Round 2.7 — implemented, backend integration tested.** The normal iPhone app launch now uses the designated hosted Supabase project for anonymous sign-in, public invitations, photo joins and per-element canvas updates. This supersedes device-only persistence and the 600-second demo fixture for the connected build; the optional local demo keeps its own data and behavior. Implementation is present in [1b3a47c](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/1b3a47c). Verified simulator compilation, local DB regressions, local and hosted HTTP integration with three distinct anonymous sessions, and hosted migration history. The device build was signed, installed and launched on the paired iPhone. The simulator exposed an unsigned Keychain failure; added a simulator-only session fallback, sign-in rate-limit backoff and compatibility decoding for incomplete stored themes. Corrected the cloud invitation badge to one hour. Physical two-phone acceptance and distribution are pending. Cloud private invites, rendered covers and archive files, dedicated follow personas and adjacent photo-layer moves remain outside this slice. [References](SOURCES.md#2026-12-04--connect-the-iphone-app-to-the-supabase-test-project) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--connect-the-iphone-app-to-the-supabase-test-project).

### 2026-12-04 — Verify server seat count in the connected app

Round 2.7 follow-up. The simulator displayed the hosted test invitation and downloaded cover. Updated Discover and journal labels to use the backend participant count because visitor list cards download only the cover photo. The signed app launched on the paired physical iPhone. Two-phone interaction and distribution remain pending. [References](SOURCES.md#2026-12-04--verify-server-seat-count-in-the-connected-app) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--connect-the-iphone-app-to-the-supabase-test-project).

### 2026-12-04 — Keep the sticker picker at the bottom

Round 2.7 layout fix. Constrained the sticker row to its button height in the bottom safe-area shelf. Signed iPhone build passed, installed and launched on the paired phone. Visual retest of Insert mode remains pending. [References](SOURCES.md#2026-12-04--keep-the-sticker-picker-at-the-bottom) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--keep-the-sticker-picker-at-the-bottom).

### 2026-12-04 — Identify oversized yellow test note

Round 2.7 documentation-only. Compared fixture text, color and sizing against the screenshot. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--identify-oversized-yellow-test-note) · [Sources](SOURCES.md#2026-12-04--identify-oversized-yellow-test-note).

### 2026-12-04 — Apply the one-hour deadline throughout the app

Round 2.7 fix. The existing one-hour rule now supersedes the native ten-minute paths: new local invitations, default active fixtures, and live frame and thumbnail color progress use the shared duration. Hosted expiration still comes from the server. Renamed the demo button to reflect immediate expiry, and kept saved expiration timestamps. A focused Swift check passed at the window boundaries and midpoint, and the iOS simulator build passed. Visual retest remains open. [References](SOURCES.md#2026-12-04--apply-the-one-hour-deadline-throughout-the-app) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--apply-the-one-hour-deadline-throughout-the-app).

### 2026-12-04 — Following search TODO and sticker storage

Round 2.7 documentation-only. Added a [Following search TODO](docs/backend/Curio_Supabase_Migration_2026-12-03.md) and verified sticker storage from source. Search implementation remains pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--following-search-todo-and-sticker-storage) · [Sources](SOURCES.md#2026-12-04--following-search-todo-and-sticker-storage).

### 2026-12-04 — Use pencil brown for deadline frames

Round 2.7 visual fix. Invitation cards and compact thumbnails now progress from cream to the approved pencil brown over one hour, and saved cards use the same brown. This supersedes the previous plum endpoint. Adjusted the caption color crossover for the warmer gradient. The iOS simulator build passed; visual review remains open. [References](SOURCES.md#2026-12-04--use-pencil-brown-for-deadline-frames) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--use-pencil-brown-for-deadline-frames).

### 2026-12-04 — Centered invitation prototype

Design prototype: centered invitation cover, photo selection, confirmation and participant view. Tested both sample and local-file joins and restart in Chromium at 390 × 844. Native iPhone verification remains open. [Current prototype](prototype/ui/index.html) · [Archived UI](prototype/ui/past/round1/index.html) · [References](SOURCES.md#2026-12-04--centered-invitation-prototype) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--centered-invitation-prototype).

### 2026-12-04 — Photo-first layout

Revised the [current invitation](prototype/ui/index.html) as a photo-first mobile page and desktop spread. Preserved the [previous centered prototype](prototype/ui/past/centered-invitation/index.html). Chromium checks covered 390 and 1024 px layouts, image loads and both join paths. Design study only. [Sources](SOURCES.md#2026-12-04--photo-first-layout) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--photo-first-layout).

### 2026-12-06 — Native invitation, title, and Following

**Round 2.8 — native invitation and title editing.** Replaced the previous native invitation cover with the photo-first composition adapted from `80b818a`. The join action lives in the spread and follows live capacity and expiry. The journal creator can select the fixed prompt title and change only its color. Simulator build passed; a runtime fixture verified title color data survives a fresh local store load and stays out of the canvas layer stack. The paired physical iPhone was unavailable, and simulator screenshot capture stalled, so visual and gesture acceptance remains open.

**Round 2.9 — Following.** Added search by display name or profile ID and follow/unfollow for the local demo and hosted client. A simulator runtime fixture verified local search and saved follow/unfollow across store reloads. The local Supabase database passed the authenticated search, follow, unfollow, isolation, and unauthenticated permission checks. Hosted deployment and two-phone verification remain open. Private invitation access rules are still provisional, and cloud adjacent layer moves, rendered exports, pagination, and TestFlight remain queued. [References](SOURCES.md#2026-12-06--native-invitation-title-and-following) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--bring-the-invitation-design-to-iphone-and-begin-the-remaining-work).

### 2026-12-06 — Add email login and editable profiles

**Round 2.10.** New connected launches use email/password instead of automatic anonymous sign-in, with registration, confirmation instructions, sign-out and separate session storage. The existing demo mode remains available. The user's display name and optional compressed avatar are saved through account-scoped RPCs. Simulator build, local Auth and profile HTTP integration, and local SQL profile isolation and avatar tests passed. Hosted migration, email-delivery verification and iPhone UI retest remain open. Existing anonymous journals are not automatically reassigned to an email account. [References](SOURCES.md#2026-12-06--add-email-login-and-editable-profiles) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--add-email-login-and-editable-profiles).

### 2026-12-06 — Establish three layers of interface hierarchy

**Round 2.11.** Added the three-layer hierarchy to the visual guide. The native invitation uses a compact Discover heading, a 10-point gap between the print and question, a 28-point question, a combined status with final-five-minute emphasis, and one join action. Join confirmation prioritizes the new photo and creation proceeds through photo, question, and style. Background controls are grouped in a disclosure. The journal uses independent ivory bars and contrast-aware header text, with a solid backing over patterns and contrasting backing for custom colors where needed. Simulator compilation and sample contrast checks passed. The five-second participant test, dedicated Settings categories, and pending-invitation Inbox ordering remain open. [References](SOURCES.md#2026-12-06--establish-three-layers-of-interface-hierarchy) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--establish-three-layers-of-interface-hierarchy).

### 2026-12-06 — Pull current repository state

Round 2.11 documentation-only bookkeeping. Confirmed local main and origin/main at `ae7db7a` without changing app source or running a build. Existing `.DS_Store` and Xcode UI-state changes were preserved and excluded. [References](SOURCES.md#2026-12-06--pull-current-repository-state) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--pull-current-repository-state).

### 2026-12-06 — Repair hosted profile save

Round 2.11 deployment fix. Applied the two pending migrations and confirmed a generated JPEG avatar and display name round-tripped through the hosted profile RPCs. Owner-device retry pending. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--repair-hosted-profile-save) · [Sources](SOURCES.md#2026-12-06--repair-hosted-profile-save).

### 2026-12-06 — Preview opposite-corner photo resizing

Round 2.11 interaction study. Built a conversational preview with four handles, a fixed opposite corner and preserved aspect ratio. A geometry check passed for all four corners. The existing native editor still uses its prior resize implementation. The fixed opposite corner would supersede fixed-center scaling during a corner drag if approved; photos remain locked against direct dragging. [References](SOURCES.md#2026-12-06--preview-opposite-corner-photo-resizing) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--preview-opposite-corner-photo-resizing).

### 2026-12-06 — Apply four-corner resizing in the iOS app

**Round 2.12.** All four square handles now keep the opposite corner fixed while preserving the photo's aspect ratio and angle. The compensation changes the photo center without allowing a direct move gesture. The editor keeps its existing selection and rotation controls and adds no preview guides. A single mark saves scale, angle and normalized offset, with compatibility for earlier scale and angle marks. Forty-eight geometry checks and iOS Simulator compilation passed. The connected physical device was unavailable, so installation and a gesture retest remain open. [References](SOURCES.md#2026-12-06--apply-four-corner-resizing-in-the-ios-app) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--apply-four-corner-resizing-in-the-ios-app).

### 2026-12-06 — Pull after four-corner resize update

Round 2.12 documentation-only bookkeeping. Confirmed local main and origin/main at `cee2439`; no app source was changed and no build was run. Existing `.DS_Store` and Xcode UI-state changes were preserved and excluded. [References](SOURCES.md#2026-12-06--pull-after-four-corner-resize-update) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--pull-after-four-corner-resize-update).

### 2026-12-06 — Diagnose LLDB RPC Server exit

Round 2.12 documentation-only diagnosis. The owner supplied an Xcode alert showing that LLDB RPC Server exited; a fresh Xcode project build passed in 0.124 seconds with no errors, so no app source was changed. App launch/debugger reconnection remains to be retried if the alert recurs. [References](SOURCES.md#2026-12-06--diagnose-lldb-rpc-server-exit) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--diagnose-lldb-rpc-server-exit).

### 2026-12-06 — Lock photo centers and show creation progress

**Round 2.13.** Restored fixed-center photo scaling and rotation. All four handles scale proportionally by their distance to the image center. The editor ignores saved photo offsets from Round 2.12 to restore the original position. Connected all four decoration handles and kept the opposite corner fixed during decoration resizing. Added a top progress bar for Photo, Question, and Style. Ninety-six geometry checks, a signed iOS build, and an iOS Simulator build passed. Simulator launch and interactive verification were not confirmed. The physical iPhone was unavailable during installation, so on-device gesture and visual checks remain open. [References](SOURCES.md#2026-12-06--lock-photo-centers-and-show-creation-progress) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--lock-photo-centers-and-show-creation-progress).

### 2026-12-06 — Rotate stickers around their visible center

Round 2.13 gesture fix in `JournalArt.swift`. Rotation previously applied to the unscaled selection center after a top-left-anchored scale. The rotation handle and two-finger rotation now use the displayed selection center. Offset compensation preserves saved placements and keeps the center fixed when the new angle is saved. Verified 180 geometry cases spanning scale, location, angle, and persistence-equivalent rendering. Signed iOS and Simulator builds passed. The physical iPhone rejected installation with CoreDevice error 4016, so interactive gesture verification remains open. [References](SOURCES.md#2026-12-06--rotate-stickers-around-their-visible-center) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--rotate-stickers-around-their-visible-center).

### 2026-12-06 — Keep dropped stickers in place

Round 2.13 client fix. The editor immediately displays a moved sticker while saving. A delayed acknowledgement for an earlier move preserves the latest drop. A rejected final move restores the last confirmed position and sets the existing error notice. A controlled Swift regression check passed for immediate display, two rapid moves, rollback and success. Signed iOS and Simulator builds passed. Physical installation was blocked by CoreDevice error 4016. On-device visual verification remains open. The dialogue also backfills the earlier timer report. [References](SOURCES.md#2026-12-06--keep-dropped-stickers-in-place) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--keep-dropped-stickers-in-place).

### 2026-12-09 — Curio repository inventory

Round 2.13 documentation-only. Added the [Chinese repository inventory](docs/progress/Curio_Repository_Inventory_2026-12-09.md) for the 495-file baseline at `0ec0c46`, covering the active app, Week 12 branch, historical prototypes, assets and backend. Verified the GitHub branches, tags and fork list and checked the inventory targets against the tracked tree. Historical app test gaps remain open. [References](SOURCES.md#2026-12-09--curio-repository-inventory) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--curio-repository-inventory).

### 2026-12-09 — Inspect saved covers and refresh timing

Round 2.13 documentation-only diagnosis. Checked the three archived cards against hosted database and Storage metadata. Each photo contribution had a matching object, while each list entry supplied one invitation photo. Confirmed shared polling, sequential image loads and on-open member detail lookup from source. No device timing trace or image decoding test. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--inspect-saved-covers-and-refresh-timing) · [References](SOURCES.md#2026-12-09--inspect-saved-covers-and-refresh-timing).

### 2026-12-09 — Explore an Ongoing home without an Inbox tab

Round 2.13 external design study and documentation only. The current Inbox lists member journals with activity after their contribution, including expired journals when eligible. Mine already lists active and saved journals. The prototype defaults to Discover, adds a shared Ongoing strip to Discover and Following, marks new activity per journal, and moves profile, settings, and archives behind Mine. Simulated joining, creating, expiry, archive navigation, profile editing, and Following behavior. Chrome passed 21 checks at both 320 and 468 px, and the initial layout was visually reviewed. No iOS source, backend, or production navigation changed. A peer usability test and any future invitation-notification requirements remain open. [References](SOURCES.md#2026-12-09--explore-an-ongoing-home-without-an-inbox-tab) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--explore-an-ongoing-home-without-an-inbox-tab).

### 2026-12-09 — Classify active and historical files on main

Round 2.13 documentation-only. Updated the [repository inventory](docs/progress/Curio_Repository_Inventory_2026-12-09.md) with the status and purpose of all 496 tracked files and the role of each project area. Checked inventory links and Xcode target, source and design references. Asset reachability was reviewed statically. [References](SOURCES.md#2026-12-09--classify-active-and-historical-files-on-main) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--classify-active-and-historical-files-on-main).

### 2026-12-09 — Ship the Ongoing home and preserve the Inbox version

**Round 2.14.** Preserved the previous native app at [legacy-inbox-round-2.13](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/legacy-inbox-round-2.13) from [87cbbde](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/87cbbde). The updated SwiftUI app defaults to Discover with a horizontal Ongoing strip for active created and joined journals, a Following filter, and a top-right Mine shortcut with nested settings. Kept New Journal at bottom right. Shelf cards open the journal directly, expired member journals move to Mine under Saved journals, and activity indicators store viewing history separately for each account on that device. Hosted feed indicators use available participant counts and cover data, so they do not track canvas edits or sync read status across devices. Focused Swift checks passed for membership, filters, deadline transitions, activity persistence, account isolation, and cover-only participant totals. Signed iOS and Simulator builds passed. Installed and launched on the paired iPhone; touch flows were not manually exercised and the Simulator install timed out. [References](SOURCES.md#2026-12-09--ship-the-ongoing-home-and-preserve-the-inbox-version) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--ship-the-ongoing-home-and-preserve-the-inbox-version).

### 2026-12-09 — Research a repository layout by purpose

Documentation-only external study and owner decision record. Round labels remain historical milestones and are superseded as an organizing convention for current code. The first prototype image at the repository root is historical. The proposed layout puts the current native app under `ios/`, the browser invitation study under `design/`, and previous prototypes and the old Firebase experiment under `history/`. Reviewed the tracked tree and Xcode's relative font and source paths. Paths have not been migrated or build-tested. [References](SOURCES.md#2026-12-09--research-a-repository-layout-by-purpose) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--research-a-repository-layout-by-purpose).

### 2026-12-09 — Wait for complete cloud journals on opening

Round 2.15. Signed-in startup and foreground return wait for the profile, visible feed, member interiors and readable images. An interrupted image fetch or membership-count mismatch keeps the loading screen up for retry. Visitors receive the invitation photo. Archived grid placement now uses the creator as the common center, superseding viewer-specific placement. An isolated Swift check exercised failed image, retry, count mismatch, complete three-photo layout, visitor data and foreground revalidation. Signed device build, install and launch succeeded. Real-account visual acceptance and pre-rendered Storage files remain open. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--wait-for-complete-cloud-journals-on-opening) · [Sources](SOURCES.md#2026-12-09--wait-for-complete-cloud-journals-on-opening).

### 2026-12-09 — Explain small-feed startup latency

Round 2.15 documentation only. Clarified why a small feed can wait on sequential network requests and that the three-second poll interval follows the first fetch. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--explain-small-feed-startup-latency) · [Sources](SOURCES.md#2026-12-09--explain-small-feed-startup-latency).

### 2026-12-09 — Assess a bounded startup feed

Round 2.15 documentation-only external study. Proposed one startup summary response with independent Discovery and Archive cursors. No app changes or timing measurements. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--assess-a-bounded-startup-feed) · [Sources](SOURCES.md#2026-12-09--assess-a-bounded-startup-feed).

### 2026-12-11 — Live testing access

Round 2.15 documentation only. Verified device discovery. App interaction remains untested. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--live-testing-access) · [Sources](SOURCES.md#2026-12-11--live-testing-access).

### 2026-12-11 — Branch test priorities

Round 2.15 documentation only. Compared four remote heads and recorded test priorities. No new runtime tests. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--branch-test-priorities) · [Sources](SOURCES.md#2026-12-11--branch-test-priorities).

### 2026-12-11 — Fill saved journal gaps with photo colors

**Round 2.16.** The owner extended the [earlier Discover proposal](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/a178b70) to saved journal covers. This supersedes the paper-colored archive vacancies. Mine samples all available photo thumbnails in the background, caches up to five common colors per photo set, and fills vacant squares in a reproducible shuffled order. Existing archives use the new rendering on display. Photo IDs, contributor counts and creator-centered placement are preserved. Verified synthetic PNG colors, invalid input, repeated runs and one through nine photo layouts. Both Xcode builds passed using the project’s existing dependency cache after the temporary checkout failed. Installed and launched on the paired iPhone. Real-account visual review remains open. [Design](docs/design/Curio_Visual_Guide.md#saved-journal-covers--december-11-2026) · [Sources](SOURCES.md#2026-12-11--fill-saved-journal-gaps-with-photo-colors) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--fill-saved-journal-gaps-with-photo-colors).

### 2026-12-11 — Journal scroll preview

Round 2.15 documentation only. Recorded a chat comparison of direct swiping and short or long editor rails. Script syntax checked. No app changes or native interaction tests. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--journal-scroll-preview) · [Sources](SOURCES.md#2026-12-11--journal-scroll-preview).

### 2026-12-11 — Provision ten cartoon testers

Round 2.16 hosted test data and documentation only. Provisioned tester1 through tester10 after a collision check, with distinct passwords, illustrated avatars and varied tester-only follow relationships. Verified ten logins and 38 image downloads across ten journals, including a last-seat invitation, a full journal and a non-member interior denial. Journals retain their ordinary one-hour deadlines. Account switching was checked through Auth and source inspection, with no physical UI retest. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--provision-ten-cartoon-testers) · [References](SOURCES.md#2026-12-11--provision-ten-cartoon-testers).

### 2026-12-11 — Nine segment journal rail

**Round 2.17.** After the [initial preview](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/12a4ccf) and two chat trials, the owner chose nine segments to explain the apparent early stop. Replaced the fixed editor rail, aligned interface colors with pencil brown, and updated the requested records. Simulator and unsigned iOS builds and rail scale checks passed. Live joins, toolbar clearance and accessibility await device testing. [Progress](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--nine-segment-journal-rail) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--nine-segment-journal-rail) · [Sources](SOURCES.md#2026-12-11--nine-segment-journal-rail).

### 2026-12-11 — Rail installation test

Round 2.17 tests and documentation for [039fdcf](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/039fdcf). Signed build, physical installation, phone and simulator launches and expanded Swift checks passed. Simulator captures stalled. Visual and two-device acceptance remain open. [Test report](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--rail-installation-test) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--rail-installation-test) · [Sources](SOURCES.md#2026-12-11--rail-installation-test).

### 2026-12-11 — Photo edge rail endpoint

Round 2.17 fix following [installation tests](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/1038cc5). JournalArt.swift now derives the unlocked endpoint from the bottom print edge instead of trailing paper. Added short-page, two-photo and shelf regression checks. Swift tests and both Xcode builds passed. Updated build not installed or visually verified. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--photo-edge-rail-endpoint) · [Sources](SOURCES.md#2026-12-11--photo-edge-rail-endpoint) · [Progress](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--photo-edge-rail-endpoint).

### 2026-12-11 — Final presentation workflow

Round 2.17 documentation only. Revised a local slide deck outside Git. Checked package integrity, renders and unchanged slide XML. Staged examples do not verify live sync. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--final-presentation-workflow) · [Sources](SOURCES.md#2026-12-11--final-presentation-workflow).

### 2026-12-11 — Nine member edit stress test

Round 2.17 test and documentation only. Added a disposable PostgreSQL test for concurrent journal RPCs. Three full trials passed with 1,050 independent saves and expected conflict handling. Hosted behavior and physical device latency remain untested. [Results](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--nine-member-edit-stress-test) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--nine-member-edit-stress-test) · [Sources](SOURCES.md#2026-12-11--nine-member-edit-stress-test).

### 2026-12-11 — Measure return to app loading

Round 2.16 documentation-only measurement. The current foreground gate reloads member interiors, including archives. One Mac HTTP sample with 11 visible journals and four memberships spent 294 ms on the profile, 253 ms on the feed and 2489 ms on sequential interiors. The concurrent sample completed in 1157 ms with matching counts. Device startup, downloads and rendering were outside these samples. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--measure-return-to-app-loading) · [References](SOURCES.md#2026-12-11--measure-return-to-app-loading).

### 2026-12-11 — Next step for returning to Curio

Round 2.17 documentation only. Recorded the foreground loading delay as an open next step with proposed iPhone checks. [Report](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--next-step-for-returning-to-curio) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--next-step-for-returning-to-curio) · [Sources](SOURCES.md#2026-12-11--next-step-for-returning-to-curio).

### 2026-12-11 — Visible rail endpoint

Round 2.17 follow-up to [a7c73c4](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/a7c73c4). Replaced inferred viewport height for the endpoint with direct screen-edge comparison. Swift tests and isolated signed build passed. Phone version retained by request, visual behavior unverified. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--visible-rail-endpoint) · [Sources](SOURCES.md#2026-12-11--visible-rail-endpoint) · [Progress](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--visible-rail-endpoint).

### 2026-12-11 — Stay Curious and journal opening

Round 2.17 UI and navigation fix. Stay Curious and Active supersede the Discover heading and Ongoing label on Home. The bottom-right New Journal button grows from 52 to 66 pt with a pencil-brown background and white plus. After publishing or joining, the client previously opened the thread before the updated feed arrived. It now displays progress until a complete member snapshot arrives and offers a way home during longer waits. Real missing-thread errors remain available. Isolated Swift checks exercised slow and absent feed entries, delayed membership, failed image reads and retry, duplicate taps, successful joins, backing out and upload errors. Both Xcode builds passed. Reviewed an isolated simulator home capture and installed and launched the iPhone build. A real-account publish under slow networking remains unverified. [Sources](SOURCES.md#2026-12-11--stay-curious-and-journal-opening) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--stay-curious-and-journal-opening).

### 2026-12-11 — Three notebook examples

Round 2.17 documentation only. Updated local PowerPoint slide 5 with three design examples. Checked the rendered slide and compared slide parts. No native UI change. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--three-notebook-examples) · [Sources](SOURCES.md#2026-12-11--three-notebook-examples).

### 2026-12-11 — Redesign the New Journal button

Round 2.17 visual refinement. Home uses the original hand-drawn plus as a white template on a brown circle with an ivory edge and ochre backing. The 66 pt button depresses toward its ochre backing over 120 ms. Reduce Motion keeps the face still and darkens it on touch. Verified the signed device build and reviewed the rendered Home view with sample photos in an isolated iPhone simulator. Physical press behavior remains untested. [Sources](SOURCES.md#2026-12-11--redesign-the-new-journal-button) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--redesign-the-new-journal-button).

### 2026-12-11 — Install build 21703

Round 2.17 deployment record only. The owner requested replacing the previous phone build. Signed workspace build 21703 installed and launched. Rail math passed, visual retest pending. [Progress](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--install-build-21703) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--install-build-21703) · [Sources](SOURCES.md#2026-12-11--install-build-21703).

### 2026-12-11 — Shared photo layers

Round 2.17 editor fix. JournalArt, CurioStore and CurioCloud enable owner-only Back and Front in shared journals and restore untouched photos between lower and upper layers on refresh. Local demo moves remain single-step. No schema change. Signed iOS and simulator builds passed. Two readers in an isolated PostgreSQL test agreed on nine photos and a sticker. Swift decoded all five order snapshots, retaining scale 1.35 and rotation 23°. Ownership, stale revision and deletion checks passed. Hosted two-phone interaction remains untested. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--shared-photo-layers) · [Sources](SOURCES.md#2026-12-11--shared-photo-layers)

### 2026-12-11 — Locate the Curio presentations

Round 2.17 documentation only. Verified access to two local decks and read the opening slide text. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--locate-the-curio-presentations) · [Sources](SOURCES.md#2026-12-11--locate-the-curio-presentations).

### 2026-12-11 — Purpose and four builds

Round 2.17 documentation only. Revised the local PowerPoint purpose, flow and progress comparison. Verified package integrity, rendered slides and compared slide XML. Staged views do not verify network behavior. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--purpose-and-four-builds) · [Sources](SOURCES.md#2026-12-11--purpose-and-four-builds).

### 2026-12-11 — Behind the shared canvas

Round 2.17 documentation only. Local Final V2 slide 8 explains 3/9 membership, account and journal records, photo storage and independent edits. Its table covers incomplete covers, sticker snapback and last-seat contention. Package, layout, reimport and visual checks passed. All twelve other slides were byte-identical. No new device testing. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--behind-the-shared-canvas) · [Sources](SOURCES.md#2026-12-11--behind-the-shared-canvas).

### 2026-12-11 — Lessons for What I learned

Documentation only. Checked slide 10, dialogue examples, refresh logic and recorded measurements for a text response. The local stress test and Mac HTTP comparison leave physical-device behavior open. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--lessons-for-what-i-learned) · [Sources](SOURCES.md#2026-12-11--lessons-for-what-i-learned).

### 2026-12-11 — Step through journal layers

Round 2.17 editor correction. Supersedes [edge-only photo controls](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/03b26fab5a659a5829b7ade5c57d41ca97cf8fd6). JournalArt shares Back and Forward for photos and decorations and reports the selected photo’s level. CurioStore queues adjacent moves. CurioCloud restores the optional order key from existing payloads, with legacy order as fallback. Old clients cannot show intermediate keys reliably. No database migration. Signed device and simulator builds passed. [Swift checks](scripts/check-journal-layers.sh) covered a photo between stickers, repeated moves, limits, reload and retained pose. Two isolated PostgreSQL readers agreed on saved keys. Live two-phone behavior remains unverified. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--step-through-journal-layers) · [Sources](SOURCES.md#2026-12-11--step-through-journal-layers)

### 2026-12-11 — Following behavior review

Documentation only. Reviewed the Follow and Unfollow controls, count, directory limits, invitation filters and membership boundaries. No live account check or app changes. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--following-behavior-review) · [Sources](SOURCES.md#2026-12-11--following-behavior-review).

### 2026-12-11 — Follower clarification

Documentation only. The owner clarified “Follow 2” as Follower. Reviewed the reverse direction in source without live account testing. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--follower-clarification) · [Sources](SOURCES.md#2026-12-11--follower-clarification).

### 2026-12-11 — Install build 21704

Round 2.17 deployment record only. Built [one-step photo and decoration controls](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/0cbb0d6) with a build-time version override. Verified signature, upgraded the connected iPhone from 21703 to 1.0 (21704), launched the app and matched its running process to the installed container. Local layer and rail checks passed. Physical control interaction and two-phone synchronization remain open. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--install-build-21704) · [Sources](SOURCES.md#2026-12-11--install-build-21704).

### 2026-12-11 — Curio investor questions

Round 2.17 documentation only. Reviewed the local deck and proposed investor questions and pilot measures. Market demand, pricing and retention remain hypotheses. No deck or product edits. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--curio-investor-questions) · [Sources](SOURCES.md#2026-12-11--curio-investor-questions).

### 2026-12-11 — Switch tester accounts

Round 2.17 test utility. ContentView, CurioCloud and CurioStore add ten Debug choices above Sign out. Successful switches clear account state and return to Mine. Sign out leaves remembered tester logins available on that device. Automated review blocked bulk credential transfer, so the installed build uses manual first sign-in. Signed iOS Debug and simulator Release builds passed. Confirmed 21706 installed and running, Release excludes the menu, and neither the Debug bundle nor Swift diff includes tester emails or passwords. Mocked all ten switches, mismatch and failure handling, cache reset and navigation. Physical menu taps, Keychain reuse and live account switches remain unverified. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--switch-tester-accounts) · [Sources](SOURCES.md#2026-12-11--switch-tester-accounts).

### 2026-12-11 — Everyday joy and four interface changes

Round 2.17 documentation only. Updated the local 13-slide Final V2 deck with the founder’s motivation, an illustrated group journal and four interface comparisons. Removed the old canvas preview and moved iteration to slide 6. Package, layout, reimport and visual checks passed. Slide 3 rendered identically and nine untouched slides retained their XML. The illustration does not establish real multi-device use. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--everyday-joy-and-four-interface-changes) · [Sources](SOURCES.md#2026-12-11--everyday-joy-and-four-interface-changes).

### 2026-12-11 — Journal opening date and status

Round 2.17 UI refinement and session archive. CurioStore and JournalArt replace the theme label and photo count on journal interiors with a question-first header, creator, opening date and remaining minutes or Ended. Signed iPhone and simulator builds passed, as did date, countdown, layer and rail checks. Reviewed both simulator states. Verified installation and launch of 21707. Live expiry on the phone remains open. [Session archive and preview](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--journal-opening-date-and-status) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--journal-opening-date-and-status) · [Sources](SOURCES.md#2026-12-11--journal-opening-date-and-status).

### 2026-12-11 — Active deadline colors

Round 2.17 regression fix. The new horizontal Active row used constant cream behind a live timer. ContentView and PolaroidComponents now share the one-hour paper and caption colors. The row refreshes every second. Device and simulator builds passed. Checked 1:00:00, 30:00 and 0:35 side by side. Verified iPhone 21708 installation and launch. Live phone expiry remains unverified. [Progress](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--active-deadline-colors) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--active-deadline-colors) · [Sources](SOURCES.md#2026-12-11--active-deadline-colors).

### 2026-12-11 — One-tap tester access

Round 2.17 device configuration and documentation only. Following explicit authorization, provisioned tester1 through tester10 on one paired iPhone running 21708. This supersedes the first-use prompt on that device only. The Debug app emitted the import receipt after reading all ten entries back from the device-only Keychain. The temporary import file was gone and the process was running. No live switch was performed. Other devices retain first-use sign-in. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--one-tap-tester-access) · [Sources](SOURCES.md#2026-12-11--one-tap-tester-access).

### 2026-12-11 — Replace next steps and review purpose

Presentation and documentation only. Replaced local V2 slide 11 using the matching editable Report slide. Verified ZIP integrity and compared all package parts, with changes confined to slide 11 and its relationships. Reviewed slide 2 wording in chat. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--replace-next-steps-and-review-purpose) · [Sources](SOURCES.md#2026-12-11--replace-next-steps-and-review-purpose).

### 2026-12-11 — Explain the value of Curio to a new audience

Documentation only. Reviewed the current purpose slide and proposed revised wording in chat. Audience response remains untested. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--explain-the-value-of-curio-to-a-new-audience) · [Sources](SOURCES.md#2026-12-11--explain-the-value-of-curio-to-a-new-audience).

### 2026-12-11 — Curio thesis and opening hook

Presentation only. Local Final V2 slide 2 now opens with a question about scrolling and includes the audience thesis. Verified the rendered layout with fallback fonts and compared all package parts. Only slide 2 changed. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--curio-thesis-and-opening-hook) · [Sources](SOURCES.md#2026-12-11--curio-thesis-and-opening-hook).

### 2026-12-11 — Audit main documentation and file coverage

2.17 documentation only. Clarified the product and one-hour workflow, distinguished main from preview and experiments, reconciled the backend setup notes with the December 6 deployment record, and labeled historical guidance. Checked all 501 [file entries](docs/progress/Curio_Repository_Inventory_2026-12-09.md) against Git and reviewed local links. No runtime or hosted retest. Two-device acceptance remains open. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--audit-main-documentation-and-file-coverage) · [Sources](SOURCES.md#2026-12-11--audit-main-documentation-and-file-coverage).

### 2026-12-11 — Final PowerPoint on main

2.17 documentation only. Added [the 13-slide presentation](Curio_Final_13.pptx) to the README and repository inventory. Checked ZIP integrity, slide count and byte equality with the approved export. Preview features remain on their branch. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--final-powerpoint-on-main) · [Sources](SOURCES.md#2026-12-11--final-powerpoint-on-main).

### 2026-12-11 — Five tester journals

2.17 hosted test data only. Verified 25 image downloads and rechecked the five tester1 feed entries, contributor counts and twelve marks after a timestamp display error. Device rendering remains unverified. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--five-tester-journals) · [Sources](SOURCES.md#2026-12-11--five-tester-journals).
