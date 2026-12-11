# CURIO sources and version history

The initial catalog covered CURIO through 3 December 2026, based on main at `79d91f5`, the project’s existing manifests and the design-session records. “Used” below names a specific output. Design trials outside Xcode and tools evaluated for later use are identified separately. The [project dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md) preserves the original requests. The version table below connects decisions to implementation evidence.

## Skills and tools actually used

| Source | Version evidence | What it contributed |
|---|---|---|
| [Anthropic frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | Upstream revision not recorded | Reviewed navigation, typography, theme controls and note placement. Guided the external HTML design studio. |
| [Kelvin Adithya, fun-isometric](https://github.com/kelvinkn17/skills/tree/a8f100a) | Source checkout a8f100a | Drew and exported Home, Inbox, Mine and Settings with custom cream, ink and brown fills. Tested tap-to-play in the browser. [Earlier in-repo animation study](docs/design/journal-previews/fun-isometric/README.md). |
| [Zeejay0, Gathered Scenes Zine](https://github.com/Zeejay0/gathered-scenes-zine-skill/tree/b9edb83) | v1.3 instructions, checkout b9edb83 | Used a park photo to study torn edges and composition. Personal, noncommercial reference study. |
| [Dean Peters, user-story](https://github.com/deanpeters/Product-Manager-Skills/tree/476ae12/skills/user-story) | Checkout 476ae12 | Used the template and Given/When/Then format for four stories and eleven acceptance scenarios spanning Home, initiation, joining and editing. [UX worksheet](https://chatgpt.com/library?file_id=libfile_14fd4020b04081919776f07a0847eb19&account_id=personal). |
| [Supabase Postgres Best Practices](https://github.com/supabase/agent-skills/tree/c9be0e9/skills/supabase-postgres-best-practices) | Checkout c9be0e9 | Installed and validated for schema, concurrency and row-level permission reviews. A Supabase deployment was not recorded. |
| [Rough.js](https://github.com/rough-stuff/rough), [Radix Colors](https://github.com/radix-ui/colors), [Mermaid](https://github.com/mermaid-js/mermaid), [Simple Icons](https://github.com/simple-icons/simple-icons) | 4.6.6, 3.0.0, 12.4.1, 16.39.0 respectively, external design workspace | Drew the Home divider, compared a neutral color token, rendered the invitation/access diagram, and checked a GitHub brand glyph, respectively. Only the first was drawn on the Home page. |
| [Playwright](https://playwright.dev/), [Bun](https://bun.sh/), [FFmpeg](https://ffmpeg.org/) | Tool versions not recorded here | Browser-based checks, animation export workflow and screenshots for design prototypes. Browser results and native acceptance results are recorded separately. |
| OpenAI Codex and image generation | Model or build identifiers not recorded for individual assets | Assisted with code and design review. Generated derivative botanical stickers, paper scraps, tape, and later pencil-button and logo studies. See asset manifests for source plates. |

## Artwork, photographs and type

- [Rights notices](resources/journal-shared/THIRD_PARTY_NOTICES.md) and [download records](resources/journal-shared/source-download-report.json) identify authors, upstream locations, transformations and available hashes.
- [Daily Notebook manifest](resources/journal-themes/daily-notebook/asset-manifest.json) records CocoMaterial line art. [Playful Doodle manifest](resources/journal-themes/playful-doodle/asset-manifest.json) records Pablo Stanley’s Open Doodles. Both collections are documented in the notices as CC0.
- [Botanical Scrapbook manifest](resources/journal-themes/botanical-scrapbook/asset-manifest.json) distinguishes historical scans from generated transparent stickers. Check each plate’s own credit and rights record.
- [Preview photos](docs/design/journal-previews/PREVIEW_PHOTO_SOURCES.md) use Julian Lupyan’s Central Park benches and Javier Molina’s coffee photograph. [Caveat font and authorship](resources/journal-shared/fonts/README.md) and [OFL text](resources/journal-shared/fonts/OFL-Caveat.txt) accompany the handwriting font.
- The [asset-library survey](docs/research/Curio_Scrapbook_Asset_Libraries_2026-12-03.md) covers additional candidate collections. A research link alone does not establish that an asset was bundled.

## Design and interaction references

| Question | Sources and project record |
|---|---|
| What makes a journal feel personal? | [Hobonichi examples](https://www.1101.com/store/techo/en/howtouse/), [TRAVELER’S notebook user pages](https://www.travelers-company.com/archived-posts/), [Smithsonian scrapbook](https://www.si.edu/object/archives/components/sova-aaa-thayabbo-ref346). Used to study keepsakes, marks made at different times and annotations near a photograph. [Spread references](docs/research/Curio_Journal_Spread_References.md) includes additional examples. |
| How does this differ from a blog, website or illustrated book? | [WordPress post order](https://wordpress.com/support/posts/show-your-posts-in-chronological-order/), [GOV.UK interface components](https://design-system.service.gov.uk/components/), [V&A on words and pictures](https://www.vam.ac.uk/blog/projects/turning-words-into-pictures). Comparative research for the journal canvas. |
| What informed themes, paper and mood boards? | [Three theme candidates](docs/design/Curio_Three_Scrapbook_Style_Candidates_2026-12-03.md), [style tile workflow and references](docs/design/Curio_Visual_Style_Workflow_and_Template.md), [Loose Leaf candidates](docs/design/Curio_Loose_Leaf_Study.md). The original Loose Leaf post remains unidentified. [Maira Kalman](https://mairakalman.com/the-principles-of-uncertainty), [Teesha Moore](https://blog.stampington.com/2013/07/15/artist-insights-remarkable-art-journaling-tips-from-teesha-moore/) and [Sabrina Ward Harrison](https://www.sabrinawardharrison.info/retreats1.html) appear in the design dialogue as visual references. |
| How should shared editing and navigation work? | [Coediting study](docs/research/Curio_Coediting_Research_2026-12-03.md) includes Google Slides, Canva, Adobe and Firebase references. Also considered [Apple Freeform](https://www.apple.com/newsroom/2022/12/apple-launches-freeform-a-powerful-new-app-designed-for-creative-collaboration/) and [Pinterest Shuffles](https://help.pinterest.com/en/article/shuffles). [Apple tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars) and [toolbars](https://developer.apple.com/design/human-interface-guidelines/toolbars) informed the distinction between navigation and editing actions. |

## Code and implementation documentation

- [Course repository](https://github.com/molab-itp/content-2026-ima), [course wiki](https://github.com/molab-itp/content-2026-ima/wiki), [Firestore tutorial FireCards](https://github.com/molab-itp/09-FireCards), [MakeItSo](https://github.com/molab-itp/09-MakeItSo) and [MoGallery class option](https://github.com/molab-itp/98-MoGallery-Private) provide assignment context. No code-copy attribution to these examples was established for CURIO.
- Apple frameworks imported by the native target include [SwiftUI](https://developer.apple.com/documentation/swiftui), [PhotosUI](https://developer.apple.com/documentation/photosui), [UIKit](https://developer.apple.com/documentation/uikit), [PencilKit](https://developer.apple.com/documentation/pencilkit), [Observation](https://developer.apple.com/documentation/observation) and [Foundation](https://developer.apple.com/documentation/foundation). These documentation entry points correspond to layout, image selection/capture, drawing, state and Codable persistence.
- [Firebase iOS SDK](https://github.com/firebase/firebase-ios-sdk) is pinned at 13.2.0 in the [Swift package lock](<prototype/round1/cuiro round1/cuiro round1.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved>), which also records individual transitive dependency URLs, versions and revisions. [Functions dependency declarations](prototype/round1/functions/package.json), [emulator setup](prototype/round1/FIREBASE_SETUP.md), [backend test brief](docs/backend/Firebase_Backend_Test_Brief.md) and [Firebase/Supabase comparison with official links](docs/research/Curio_Firebase_vs_Supabase_2026-12-03.md) document the backend work. The reviewed native journal checkpoint uses local persistence.
- [Swift implementation plan](docs/plans/Codex_Swift_Journal_iPhone.md), [theme implementation guide](docs/design/JOURNAL_THEME_IMPLEMENTATION.md) and [Round 2 acceptance record](docs/testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md) connect design requirements to implementation and observed tests.

## Tools evaluated for future use

- Journal style and wireframe examples reviewed directly: [Sketch Design System](https://github.com/bergside/awesome-design-skills/blob/main/registry-examples/sketch-marketing.png), [Prototype Sketching pencil example](https://github.com/jovd83/prototype-sketching-skill/blob/main/demo/screenshots/style-pencil.png), [Lowfi Sketch Wireframes example](https://github.com/3lCR3P3R/lowfi-sketch-wireframes/blob/master/examples/single_screen.png). The later logo concepts were generated separately.
- Visual and UX options reviewed: [Impeccable](https://github.com/pbakaus/impeccable), [Anthropic canvas-design](https://github.com/anthropics/skills/tree/main/skills/canvas-design), [usability-test-plan](https://github.com/SkillMedev/skills/tree/main/skills/usability-test-plan) and [shadcn/ui](https://github.com/shadcn-ui/ui). “Brand D” was mentioned but has no confirmed source.
- Project and database candidates: [senior-pm](https://github.com/alirezarezvani/claude-skills/tree/main/project-management/skills/senior-pm) and [official Firebase agent skills](https://github.com/firebase/agent-skills). The separately installed Supabase and user-story skills are listed above.

## Version and dialogue trail

| Version or checkpoint | What changed and where to inspect it |
|---|---|
| Round 1 | [Prototype entry guide](prototype/round1/START_HERE.md), [earlier AI dialogue](<prototype/round1/cuiro round1/docs/ai-dialogue/Curio_AI_Dialogue.md>) and [progress dialogue](<prototype/round1/cuiro round1/docs/ai-dialogue/Curio_Progress_Dialogue.md>) preserve the earlier flow and testing context. |
| Native Round 2 | [Collaborative journal implementation, bffb6eb](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/bffb6eb) introduced a continuous canvas with three native themes. [Implementation checkpoint](docs/progress/Curio_Round_2_Implementation_2026-12-03.md) records local persistence and build evidence. |
| External Design Studio v1 → v2 | [v1 prototype](https://chatgpt.com/library?file_id=libfile_9737781a812c8191a6796c6d5d3782d3&account_id=personal) introduced a fourth concrete theme in the browser. [v2 prototype](https://chatgpt.com/library?file_id=libfile_ce641d2fa0788191925f84f22b1503b7&account_id=personal) differentiated the four layouts and added [nine separate paper and tape stickers](https://chatgpt.com/library?file_id=libfile_89ee4cd84e908191ad4b77e295a17654&account_id=personal). These personal artifact links require owner access. |
| Native editor iterations | [Slides-style controls, a48d595](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/a48d595), [transform anchors, 4a35344](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/4a35344), [iPhone feedback, 64b467b](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/64b467b) and [scrolling and captions, 06102f5](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/06102f5) document changes after the original build. |
| Navigation and logo studies | [Animated Home](https://chatgpt.com/library?file_id=libfile_44c69a14fa3c8191bb2b64f43ed79236&account_id=personal), [pencil Home](https://chatgpt.com/library?file_id=libfile_567b1cfbec74819187f9ffe39e31ba96&account_id=personal), and [three icon-only concepts](https://chatgpt.com/library?file_id=libfile_e26d7740345081919021a40d4bb32440&account_id=personal) trace the move from an isometric button to a graphic mark. They are external studies. |

See the [canonical version history](VERSION_HISTORY.md) for subsequent updates.

## Reference use by change

### 2026-12-03 — Back swipe and full-paper editing (backfill)

Commits 31de901 and 7c00f00 cite owner iPhone feedback, JournalArt.swift and the [Round Two acceptance record](docs/testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md). The dialogue records a screenshot for the full-paper issue. Additional external references were not recorded for these historical changes.

### 2026-12-03 — Repository records audit

No external references used. Compared tracked Markdown, Git history through 7c00f00, native editor/store code, the [implementation checkpoint](docs/progress/Curio_Round_2_Implementation_2026-12-03.md), [acceptance evidence](docs/testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md) and root/archived dialogues to reconcile status. [Version entry](VERSION_HISTORY.md#2026-12-03--repository-records-audit) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--repository-records-audit).

### 2026-12-03 — Text formatting, sticker selection, and creator canvas

- [SwiftUI TextEditor](https://developer.apple.com/documentation/swiftui/texteditor?changes=_7), [format control visibility](https://developer.apple.com/documentation/swiftui/view/textinputformattingcontrolvisibility%28_%3Afor%3A%29) and [Apple WWDC25 rich-text code-along](https://developer.apple.com/videos/play/wwdc2025/280/) established that native keyboard and context-menu controls are available for attributed-string editors. Curio uses a dedicated whole-box formatting bar with SwiftUI controls and Codable box settings. No external code or assets were copied.
- Internal evidence: [JournalArt.swift](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>), [CurioStore.swift](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>), [root rules](AGENTS.md), and [Round Two acceptance](docs/testing/Curio_Round_2_Journal_Acceptance_2026-12-03.md). [Version entry](VERSION_HISTORY.md#2026-12-03--text-formatting-sticker-selection-and-creator-canvas) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--separate-note-styles-and-refine-sticker-selection).

### 2026-12-03 — Check why only four stickers appear

No external references used. Compared the picker in [JournalArt.swift](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>), the hard-coded lists in [JournalTheme.swift](<prototype/round1/cuiro round1/cuiro round1/JournalTheme.swift>), the Xcode asset catalog, and the [repository theme packs](resources/journal-themes/README.md). [Version entry](VERSION_HISTORY.md#2026-12-03--check-why-only-four-stickers-appear) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--check-why-only-four-stickers-appear).

### 2026-12-03 — Pencil Home silhouette study

OpenAI image generation produced a three-mark comparison from owner feedback.

### 2026-12-03 — Photo layer controls and resize check

No external references used. Compared the existing transforms, paper rendering, and mark persistence in [JournalArt.swift](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) and [CurioStore.swift](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>). [Version entry](VERSION_HISTORY.md#2026-12-03--photo-layer-controls-and-resize-check) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--add-photo-layer-controls).


### 2026-12-03 — CURIO pencil button family

Reference: Joyce’s selected leftmost Home pencil glyph. OpenAI ImageGen generated the matching glyph sheet. Pillow exported individual transparent PNGs.

### 2026-12-03 — Approved ochre pencil icons

Owner-approved ChatGPT ImageGen export Curio-Ochre-Pencil-Icons.zip supplied all eight PNGs. Pillow and NumPy were used to verify transparency and sample the [palette](docs/design/Curio_Ochre_Pencil_Icons.md).

### 2026-12-03 — Supabase migration readiness

The official [Swift API](https://supabase.com/docs/reference/swift/v3), [Storage access control](https://supabase.com/docs/guides/storage/security/access-control), [private media delivery](https://supabase.com/docs/guides/storage/serving/downloads) and [database backups](https://supabase.com/docs/guides/platform/backups) informed client integration, scoped media access and independent media recovery. Internal evidence: [CurioStore.swift](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>) and [owner decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md). [Version](VERSION_HISTORY.md#2026-12-03--supabase-migration-readiness) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--supabase-migration-readiness).

### 2026-12-03 — Apply the ochre pencil button system

Used the owner-approved original PNGs from [commit 7f037d4](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/7f037d4c9b03aa3809bf90d37eb288a5415985f4), the [icon color and sampling guide](docs/design/Curio_Ochre_Pencil_Icons.md), and the owner’s supplied design description. The existing artwork was reused without new external assets. [Version entry](VERSION_HISTORY.md#2026-12-03--apply-the-ochre-pencil-button-system) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--define-the-hand-drawn-app-shell-design-language).

### 2026-12-03 — Supabase test personas, journal lifecycle, and scaling options

Supabase [Compute and Disk](https://supabase.com/docs/guides/platform/compute-and-disk) and [Read Replicas](https://supabase.com/docs/guides/platform/read-replicas) informed the scale tradeoffs. Internal evidence: [latest owner decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) and [migration plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md).

### 2026-12-03 — Cover thumbnails, archive format, and index timing

Supabase [Query Optimization](https://supabase.com/docs/guides/database/query-optimization), [Compute and Disk](https://supabase.com/docs/guides/platform/compute-and-disk), and [Read Replicas](https://supabase.com/docs/guides/platform/read-replicas) informed query-driven indexing and scaling tradeoffs. Internal evidence: [migration plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md), [owner decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) and [JournalView.swift](<prototype/round1/cuiro round1/cuiro round1/JournalView.swift>).

### 2026-12-03 — Data modeling and Supabase skills

The [Supabase agent-skills repository](https://github.com/supabase/agent-skills/tree/main/skills) verified the [Postgres best practices skill](https://github.com/supabase/agent-skills/tree/main/skills/supabase-postgres-best-practices) and the [Supabase platform skill](https://github.com/supabase/agent-skills/tree/main/skills/supabase). Codex skill-installer guidance informed installed versus available discovery. Internal context: [migration plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md).

### 2026-12-03 — Install Supabase skills and define the data model

- Official [Postgres best practices](https://github.com/supabase/agent-skills/tree/main/skills/supabase-postgres-best-practices) v1.1.1 (MIT) informed constraints, foreign-key and composite indexes, short transactions and RLS query patterns. Official [Supabase skill](https://github.com/supabase/agent-skills/tree/main/skills/supabase) v0.1.2 and the Codex skill-installer informed platform verification and installation.
- Supabase [changelog](https://supabase.com/changelog.md), [API grants](https://supabase.com/docs/guides/api/securing-your-api), and [RLS guide](https://supabase.com/docs/guides/database/postgres/row-level-security) informed the distinction between API exposure, membership policies and server-only writes. Internal evidence: [product decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md), [migration plan](docs/backend/Curio_Supabase_Migration_2026-12-03.md), [schema contract](docs/backend/Curio_Supabase_Schema_2026-12-03.md) and [dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-03--install-supabase-skills-and-define-the-data-model).

### 2026-12-04 — Supabase deployment readiness

The installed Supabase and Postgres best-practices skills and [Supabase local development guide](https://supabase.com/docs/guides/local-development) informed the migration and validation sequence. Internal evidence: [schema specification](docs/backend/Curio_Supabase_Schema_2026-12-03.md), tracked-file inventory at 4614854 and executable discovery on Dec 4.

### 2026-12-03 — Approved typography

Approved second lettering study (Playful pencil app labels), generated for CURIO. [Patrick Hand font and matching OFL notice](https://github.com/google/fonts/tree/main/ofl/patrickhand). Pillow and NumPy were used for paper sampling and transparent exports.

### 2026-12-04 — Integrate the approved native typography

- [Approved typography and title artwork](docs/design/Curio_Typography.md), [checked-in Patrick Hand and its license](resources/journal-shared/fonts/README.md) ([OFL notice](resources/journal-shared/fonts/OFL-PatrickHand.txt)) and asset commit `8fa83ed` supply the existing artwork, color and font. The target refers to the existing font and notice directly.
- [Apple’s UIAppFonts documentation](https://developer.apple.com/documentation/bundleresources/information-property-list/uiappfonts) and [SwiftUI’s relative custom font API](https://developer.apple.com/documentation/swiftui/font/custom(_:size:relativeto:)) informed font registration and Dynamic Type. Internal evidence: [CurioTypography.swift](<prototype/round1/cuiro round1/cuiro round1/CurioTypography.swift>), [ContentView.swift](<prototype/round1/cuiro round1/cuiro round1/ContentView.swift>) and the iPhone 17 simulator verification in the [version entry](VERSION_HISTORY.md#2026-12-04--integrate-the-approved-native-typography). [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--integrate-the-approved-native-typography).

### 2026-12-04 — First Supabase migration and local acceptance

Supabase [CLI release](https://github.com/supabase/cli/releases/tag/v3.5.0) and [native runtime documentation](https://supabase.com/docs/guides/local-development/docker-and-native-runtimes) informed local setup; the installed Supabase and Postgres best-practices skills informed grants, RLS, row locking and index choices. Internal evidence: [schema specification](docs/backend/Curio_Supabase_Schema_2026-12-03.md), [migration](supabase/migrations/20261204050903_curio_initial.sql) and [acceptance runner](supabase/tests/initial_backend.py).

### 2026-12-04 — Where Curio data is stored

No external references used. Internal evidence: Supabase native stack PostgreSQL data directory under the Mac user's `~/.supabase/stacks/`, [local backend setup](supabase/README.md), and [Swift local persistence](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>).

### 2026-12-04 — Can multiple phones share a test journal?

No external references used. Checked [Swift persistence](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>) and [local Supabase setup](supabase/README.md).

### 2026-12-04 — Scope of hosted Supabase test deployment

The [Supabase local and hosted CLI guide](https://supabase.com/docs/guides/local-development/local-and-hosted-projects) informed target verification and migration preview. Internal evidence: [local rollout instructions](supabase/README.md) and [first migration](supabase/migrations/20261204050903_curio_initial.sql).

### 2026-12-04 — Detailed Supabase test project setup

Supabase [regions](https://supabase.com/docs/guides/platform/regions), [billing](https://supabase.com/docs/guides/platform/billing-on-supabase), [Auth configuration](https://supabase.com/docs/guides/auth/general-configuration), [Data API security](https://supabase.com/docs/guides/api/securing-your-api), [database connections](https://supabase.com/docs/guides/database/connecting-to-postgres) and [hosted CLI workflow](https://supabase.com/docs/guides/local-development/local-and-hosted-projects) informed the setup instructions. Internal evidence: [rollout instructions](supabase/README.md) and [migration](supabase/migrations/20261204050903_curio_initial.sql).

### 2026-12-04 — Check hosted project and anonymous test sign-in

Read-only HTTPS checks returned 404 for the API root and 401 for REST and Auth requests without an API key. The [anonymous sign-in guide](https://supabase.com/docs/guides/auth/auth-anonymous) and [migration](supabase/migrations/20261204050903_curio_initial.sql) informed the distinction between a signed-in anonymous session and Curio membership.

### 2026-12-04 — What the owner needs to do for Supabase deployment

No new external references used. Relied on the prior local CLI authentication check, the project endpoint already supplied by the owner, and the [hosted rollout instructions](supabase/README.md).

### 2026-12-04 — Supabase deployment status check

No external references used. Checked local CLI authentication, recent Git history and [local acceptance instructions](supabase/README.md).

### 2026-12-04 — Deploy the first migration to the hosted test project

No new external references used. Evidence came from the official Supabase CLI project list, dry run, deployment result, remote migration history and read-only catalog checks for the [first migration](supabase/migrations/20261204050903_curio_initial.sql).

### 2026-12-04 — Verify sticker availability on current main

No external references used. Compared the local and fetched main copies of [JournalTheme.swift](<prototype/round1/cuiro round1/cuiro round1/JournalTheme.swift>) and counted the local botanical image sets. [Version](VERSION_HISTORY.md#2026-12-04--verify-sticker-availability-on-current-main) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--verify-sticker-availability-on-current-main).

### 2026-12-04 — Add all sticker packs and more shapes

Reused the tracked [Daily Notebook](resources/journal-themes/daily-notebook/asset-manifest.json) CocoMaterial SVGs (CC0-1.0), [Playful Doodle](resources/journal-themes/playful-doodle/asset-manifest.json) Open Doodles SVGs (CC0-1.0), and [Botanical Scrapbook](resources/journal-themes/botanical-scrapbook/asset-manifest.json) PNG derivatives of the documented public-domain plates. See [third-party notices](resources/journal-shared/THIRD_PARTY_NOTICES.md). No new external assets were fetched. Shapes use native paths in [JournalArt.swift](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>). [Version](VERSION_HISTORY.md#2026-12-04--add-all-sticker-packs-and-more-shapes) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--add-all-sticker-packs-and-more-shapes).

### 2026-12-04 — Week 12 review

Reviewed current Swift persistence and expiry in CurioStore.swift, the initial Supabase migration, README, and dated simulator and deployment entries in VERSION_HISTORY.md. Used the [Week 12 assignment](https://github.com/molab-itp/content-2026-ima/blob/main/weeks/12_workshop.md) for report structure.


### 2026-12-04 — Round 2 interaction-test baseline

Internal sources: owner decision in the dialogue, Git commit subjects linked in [the ledger](VERSION_HISTORY.md#documented-project-checkpoints), CurioStore.swift, the initial Supabase migration and the earlier Week 12 report. No external reference used.


### 2026-12-04 — Reusable AI project workflow

Internal references: project dialogue, milestone ledger, Week 12 review, typography rules and project lessons. These supplied the examples and decision boundaries. No external material used.

### 2026-12-04 — Pull the latest workflow documentation

No external material used. The task used Git remote state and the updated internal [AGENTS.md](AGENTS.md) to verify the pull and apply the current record workflow. [Version](VERSION_HISTORY.md#2026-12-04--pull-the-latest-workflow-documentation) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--pull-the-latest-workflow-documentation).

### 2026-12-04 — Verify Supabase commits

No external references used. Checked Git status, diff and ancestry for the migration and deployment-record commits.

### 2026-12-04 — Check whether main is current

Compared local Git status and history with GitHub's live main ref. No external reference material was used. [Version](VERSION_HISTORY.md#2026-12-04--check-whether-main-is-current) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--check-whether-main-is-current).

### 2026-12-04 — Distinguish iPhone integration from two-phone testing

No external references used. Checked [Swift persistence](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>), [backend implementation scope](supabase/README.md) and the [current decision](README.md).

### 2026-12-04 — Connect the iPhone app to the Supabase test project

Supabase [anonymous Auth](https://supabase.com/docs/guides/auth/auth-anonymous), [Storage access control](https://supabase.com/docs/guides/storage/security/access-control), [changelog](https://supabase.com/changelog.md), and the installed Supabase/Postgres skills informed anonymous sessions, immutable upload paths, trusted writes and conflict checks. Internal evidence: [Swift cloud client](<prototype/round1/cuiro round1/cuiro round1/CurioCloud.swift>), [phone-sync migration](supabase/migrations/20261204142627_curio_phone_sync.sql), [HTTP integration runner](supabase/tests/phone_sync.py), and [local database regression runner](supabase/tests/initial_backend.py). No third-party code was copied.

### 2026-12-04 — Verify server seat count in the connected app

No new external references used. Compared the simulator's hosted feed with the HTTP test's two accepted contributions and the [feed and count implementation](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>).

### 2026-12-04 — Keep the sticker picker at the bottom

No external references used. The owner's iPhone screenshot and the [journal shelf layout](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) identified the expanding horizontal picker.

### 2026-12-04 — Identify oversized yellow test note

Owner screenshot, [fixture](supabase/tests/phone_sync.py) and [renderer](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) informed the identification. No external references.

### 2026-12-04 — Apply the one-hour deadline throughout the app

No external sources used. Used the Round 2.7 rule in [README.md](README.md), the existing local and hosted expiration paths in [CurioStore.swift](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>), and the frame and thumbnail in [PolaroidComponents.swift](<prototype/round1/cuiro round1/cuiro round1/PolaroidComponents.swift>). [Version](VERSION_HISTORY.md#2026-12-04--apply-the-one-hour-deadline-throughout-the-app) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--apply-the-one-hour-deadline-throughout-the-app).

### 2026-12-04 — Following search TODO and sticker storage

No external references used. Checked [sticker rendering](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) and [cloud writes](<prototype/round1/cuiro round1/cuiro round1/CurioCloud.swift>).

### 2026-12-04 — Use pencil brown for deadline frames

Used the approved pencil brown from the internal [ochre pencil icon palette](docs/design/Curio_Ochre_Pencil_Icons.md) and the existing card and thumbnail rendering. No external material was used. [Version](VERSION_HISTORY.md#2026-12-04--use-pencil-brown-for-deadline-frames) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-04--use-pencil-brown-for-deadline-frames).

### 2026-12-04 — Centered invitation prototype

Reused the repository’s approved Discover title, Patrick Hand font and journal preview photos (coffee.webp and park.webp). Layout follows the owner’s visual hierarchy brief. The archive snapshots the Round One browser UI from bd18725.

### 2026-12-04 — Photo-first layout

Adapted the preceding invitation flow, approved Discover artwork, shared Patrick Hand font and existing coffee/park photo assets. Layout follows the owner’s visual hierarchy review.

### 2026-12-06 — Native invitation, title, and Following

Adapted the approved [photo-first browser prototype](prototype/ui/index.html) at `80b818a) using the existing SwiftUI components, journal mark store and invitation route. Used the installed Supabase and Supabase Postgres Best Practices skills, the [Supabase changelog](https://supabase.com/changelog.md), and the [database functions guide](https://supabase.com/docs/guides/database/functions) for the authenticated Following RPC boundary. Reused existing profile and follows tables. [Version](VERSION_HISTORY.md#2026-12-06--native-invitation-title-and-following) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--bring-the-invitation-design-to-iphone-and-begin-the-remaining-work).

### 2026-12-06 — Add email login and editable profiles

Used the Supabase and Supabase Postgres Best Practices skills, [Supabase changelog](https://supabase.com/changelog.md) and [password authentication guide](https://supabase.com/docs/guides/auth/passwords). Reused the native REST and Keychain plumbing and the existing profile table. [Local SQL checks](supabase/tests/account_profile.sql) · [Version](VERSION_HISTORY.md#2026-12-06--add-email-login-and-editable-profiles) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--add-email-login-and-editable-profiles).

### 2026-12-06 — Establish three layers of interface hierarchy

Used the owner’s hierarchy and contrast specifications, the existing [photo-first prototype](prototype/ui/index.html), and the approved [typography](docs/design/Curio_Typography.md) and [pencil palette](docs/design/Curio_Ochre_Pencil_Icons.md). No external assets were used. [Version](VERSION_HISTORY.md#2026-12-06--establish-three-layers-of-interface-hierarchy) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--establish-three-layers-of-interface-hierarchy).

### 2026-12-06 — Pull current repository state

No external material used. Git remote state and the internal [AGENTS.md](AGENTS.md) governed synchronization and record keeping. [Version](VERSION_HISTORY.md#2026-12-06--pull-current-repository-state) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--pull-current-repository-state).

### 2026-12-06 — Repair hosted profile save

Owner screenshot, [account migration](supabase/migrations/20261206160000_curio_account_profile.sql), [Following migration](supabase/migrations/20261206150000_curio_following.sql), hosted migration preview and authenticated HTTP requests established the missing endpoint and repair. No external material used.

### 2026-12-06 — Preview opposite-corner photo resizing

Used the visualization skill, the owner’s opposite-corner requirement, and the existing [coffee preview photo credit](docs/design/journal-previews/PREVIEW_PHOTO_SOURCES.md). No new external asset was fetched. [Version](VERSION_HISTORY.md#2026-12-06--preview-opposite-corner-photo-resizing) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--preview-opposite-corner-photo-resizing).

### 2026-12-06 — Apply four-corner resizing in the iOS app

Used the owner-approved [opposite-corner interaction](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--preview-opposite-corner-photo-resizing) and the existing photo editor and mark persistence. No new external assets or references used. [Version](VERSION_HISTORY.md#2026-12-06--apply-four-corner-resizing-in-the-ios-app) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--apply-four-corner-resizing-in-the-ios-app).

### 2026-12-06 — Pull after four-corner resize update

No external material used. Git remote state and internal repository instructions governed synchronization and record keeping. [Version](VERSION_HISTORY.md#2026-12-06--pull-after-four-corner-resize-update) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--pull-after-four-corner-resize-update).

### 2026-12-06 — Diagnose LLDB RPC Server exit

No external material used. Evidence was the owner-provided Xcode alert screenshot and a successful current-project Xcode build. [Version](VERSION_HISTORY.md#2026-12-06--diagnose-lldb-rpc-server-exit) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--diagnose-lldb-rpc-server-exit).

### 2026-12-06 — Lock photo centers and show creation progress

Used the owner’s gesture correction and screenshot, the current native editor and creation flow, and the internal [pencil palette](docs/design/Curio_Ochre_Pencil_Icons.md). No external material was used. [JournalArt.swift](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) · [ThreadViews.swift](<prototype/round1/cuiro round1/cuiro round1/ThreadViews.swift>) · [Version](VERSION_HISTORY.md#2026-12-06--lock-photo-centers-and-show-creation-progress) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--lock-photo-centers-and-show-creation-progress).

### 2026-12-06 — Rotate stickers around their visible center

Used the owner’s clarification, the existing [journal decision log](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md), and the [native mark rendering and gesture code](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>). No external material was used. [Version](VERSION_HISTORY.md#2026-12-06--rotate-stickers-around-their-visible-center) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--rotate-stickers-around-their-visible-center).

### 2026-12-06 — Keep dropped stickers in place

The owner's drag report and the Mine/Inbox screenshots informed the issue records. The [gesture renderer](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) and [store](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>) established how the gesture hands off to cloud persistence. A temporary Swift harness used the store’s edit and display code with controlled acknowledgements. No external material was used. [Version](VERSION_HISTORY.md#2026-12-06--keep-dropped-stickers-in-place) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-06--keep-dropped-stickers-in-place).

### 2026-12-09 — Curio repository inventory

Checked the [GitHub remote refs](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/branches) using `git ls-remote` and the [GitHub forks API](https://api.github.com/repos/Joyful-coder-x/Curio_2026_swift_moblie/forks) for live repository structure. Used the Git tracked tree and worktree list, `README.md`, `VERSION_HISTORY.md`, the peer-testing branch README, Xcode project settings, source paths and repository documents to identify version and file roles. No third-party material was copied or adapted.

### 2026-12-09 — Inspect saved covers and refresh timing

Used the owner's screenshot, the installed Supabase skill, the hosted read-only contribution and Storage object counts, the initial and phone-sync SQL in [migrations](supabase/migrations), and CurioStore.swift, CurioCloud.swift, ContentView.swift and PolaroidComponents.swift in the [iOS target](<prototype/round1/cuiro round1/cuiro round1>). [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--inspect-saved-covers-and-refresh-timing).

### 2026-12-09 — Explore an Ongoing home without an Inbox tab

Used the visualization skill for the in-chat study. [Meta’s Instagram Stories lesson](https://www.secure.facebook.com/business/learn/lessons/instagram-stories) informed the top-of-feed shortcut row, and [Meta’s Following feed introduction](https://about.fb.com/news/2022/03/two-new-ways-to-control-your-instagram-feed/) informed the separate Following filter. Internal evidence came from [ContentView.swift](<prototype/round1/cuiro round1/cuiro round1/ContentView.swift>) and [CurioStore.swift](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>). The mock reused the existing [pencil icons](docs/design/Curio_Ochre_Pencil_Icons.md), [typography](docs/design/Curio_Typography.md), [credited preview photos](docs/design/journal-previews/PREVIEW_PHOTO_SOURCES.md), and the existing sample photographs in [Round One UI assets](prototype/round1/ui/assets/). [Version](VERSION_HISTORY.md#2026-12-09--explore-an-ongoing-home-without-an-inbox-tab) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--explore-an-ongoing-home-without-an-inbox-tab).

### 2026-12-09 — Classify active and historical files on main

Used `git ls-files`, the existing repository inventory, the Xcode `project.pbxproj` and `Package.resolved`, `CurioCloud.swift`, `CurioStore.swift`, `JournalTheme.swift`, `JournalAppearanceViews.swift`, the journal preview HTML, and the root README and version history to identify active code, assets, build references and archived material. No external materials used.

### 2026-12-09 — Ship the Ongoing home and preserve the Inbox version

Used the approved [in-chat navigation study](#2026-12-09--explore-an-ongoing-home-without-an-inbox-tab), the [native views](<prototype/round1/cuiro round1/cuiro round1/ContentView.swift>), [store](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>), [journal surface](<prototype/round1/cuiro round1/cuiro round1/JournalArt.swift>) for marking observed activity, and existing [pencil icons](docs/design/Curio_Ochre_Pencil_Icons.md). Verified the branch snapshot with Git and the install and launch with Xcode CoreDevice. No new external materials were used. [Version](VERSION_HISTORY.md#2026-12-09--ship-the-ongoing-home-and-preserve-the-inbox-version) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--ship-the-ongoing-home-and-preserve-the-inbox-version).

### 2026-12-09 — Research a repository layout by purpose

[GitHub repository best practices](https://docs.github.com/en/enterprise-cloud@latest/repositories/creating-and-managing-repositories/best-practices-for-repositories) and [About READMEs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes) informed the root navigation recommendation. [Day Journal](https://github.com/tylorschafer/Day-Journal#project-structure) provided a small SwiftUI example with a named app directory and a direct Xcode entry link. [Ente](https://github.com/ente/ente) provided a larger photo product example organized by client, server and docs. Compared the current Curio tree, README, inventory and Xcode project font references. No assets or code copied.

### 2026-12-09 — Wait for complete cloud journals on opening

Reviewed the Supabase and Supabase Postgres best-practices skills and existing [backend migrations](supabase/migrations) for member-only interior access, contribution order and Storage permissions. Used the [native app sources](<prototype/round1/cuiro round1/cuiro round1>) for startup, polling and cover layout. A temporary Swift harness exercised the production refresh and grid code using controlled responses. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-09--wait-for-complete-cloud-journals-on-opening) · [Version](VERSION_HISTORY.md#2026-12-09--wait-for-complete-cloud-journals-on-opening).

### 2026-12-09 — Explain small-feed startup latency

Internal evidence from CurioStore.pollCloud, refreshCloud and CurioCloud.image. No external material used. [Version](VERSION_HISTORY.md#2026-12-09--explain-small-feed-startup-latency).

### 2026-12-09 — Assess a bounded startup feed

Reviewed [Matrix sync](https://matrix.org/blog/2024/10/29/matrix-2.0-is-here/) and [Mastodon timelines](https://docs.joinmastodon.org/methods/timelines/) for incremental loading. [Version](VERSION_HISTORY.md#2026-12-09--assess-a-bounded-startup-feed).

### 2026-12-11 — Live testing access

Used the openai-docs skill, [Codex features](https://developers.openai.com/codex/app/features/), README.md and local Xcode simctl and devicectl listings to distinguish device visibility from app control.

### 2026-12-11 — Branch test priorities

No external material. Compared origin heads, README.md, VERSION_HISTORY.md, legacy-inbox-round-2.13 prototype/round1/cuiro round1/cuiro round1/CurioStore.swift, week12-peer-testing README.md and experiment/bounded-startup-feed VERSION_HISTORY.md and docs/ai-dialogue/Curio_AI_Dialogue.md.

### 2026-12-11 — Fill saved journal gaps with photo colors

Used the [November 19 discussion](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-11-19--color-placeholders-for-the-discover-cover), [browser center-pixel implementation](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/d5fdb73), [SwiftUI preset colors](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/981af42), the current [creator-centered slots](<prototype/round1/cuiro round1/cuiro round1/JournalView.swift>) and [collage renderer](<prototype/round1/cuiro round1/cuiro round1/PolaroidComponents.swift>). Used self-generated color fixtures for local checks. No external material was used. [Version](VERSION_HISTORY.md#2026-12-11--fill-saved-journal-gaps-with-photo-colors) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--fill-saved-journal-gaps-with-photo-colors).

### 2026-12-11 — Journal scroll preview

User-supplied Photos 1–3 informed the peer proposal and layout. Visualize SKILL.md and mockups.md guided the chat simulation. Internal evidence came from README.md and prototype/round1/cuiro round1/cuiro round1/JournalArt.swift. Sample photos came from prototype/round1/ui/assets/1.jpg through 3.jpg. No external code imported.

### 2026-12-11 — Provision ten cartoon testers

Used the Supabase and Supabase Postgres skills, [Auth admin account creation](https://supabase.com/docs/reference/javascript/auth-admin-createuser), [Curio phone, profile and follow migrations](supabase/migrations), and the native CurioCloud.swift and CurioAccountViews.swift in the [iOS source](<prototype/round1/cuiro round1/cuiro round1>). Temporary Swift drawing code created original numbered cartoon fixtures. Auth, REST and Storage responses verified the data. [Version](VERSION_HISTORY.md#2026-12-11--provision-ten-cartoon-testers).

### 2026-12-11 — Nine segment journal rail

The owner's two chat trials and selection informed the native interaction. The earlier Visualize SKILL.md and mockups.md guided rail-trials and rail-stay using prototype/round1/ui/assets/1.jpg through 9.jpg. No external code or assets added. Internal evidence included README.md, [visual guide](docs/design/Curio_Visual_Guide.md), JournalArt.swift, CurioStore.swift, ContentView.swift, CurioAccountViews.swift, ThreadViews.swift and JournalAppearanceViews.swift under prototype/round1/cuiro round1/cuiro round1, and scripts/check-journal-rail.sh. The records reminder informed the [progress report](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--nine-segment-journal-rail).

### 2026-12-11 — Rail installation test

No external material. Used README.md, prototype/round1/cuiro round1/cuiro round1/JournalArt.swift and CurioStore.swift for rail logic and the demo flag, scripts/check-journal-rail.sh for regression checks, and Xcode build, devicectl, simctl and process results for [installation evidence](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--rail-installation-test).

### 2026-12-11 — Photo edge rail endpoint

The owner's Photo 1.jpg showed the two-photo mismatch. No screenshot copied into the repository and no external code used. Consulted README.md, docs/design/Curio_Visual_Guide.md, prototype/round1/cuiro round1/cuiro round1/JournalArt.swift and scripts/check-journal-rail.sh. [Build and regression evidence](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--photo-edge-rail-endpoint).

### 2026-12-11 — Final presentation workflow

Used the Presentations skill, supplied CURIO_Final_Presentation.pptx, README.md, VERSION_HISTORY.md, prototype/round1/cuiro round1/cuiro round1/ SwiftUI views at 1038cc5 for Simulator captures, the December 9 Ongoing prototype photos (curio-ongoing-PHOTO0, 2, 3 and 4, upstream credits unverified) and [theme study](docs/design/journal-previews/three-theme-comparison.png).

### 2026-12-11 — Nine member edit stress test

Used the Supabase skill and Supabase Postgres best practices 1.1.1 (MIT, lock-short-transactions.md) for isolation and transaction scope. Consulted the [Supabase changelog](https://supabase.com/changelog.md) and [database functions guide](https://supabase.com/docs/guides/database/functions) for context. Internal evidence: README.md, supabase/README.md, supabase/migrations/*.sql, supabase/tests/initial_backend.py and phone_sync.py for fixtures and RPCs, and CurioStore.swift, CurioCloud.swift and ContentView.swift under prototype/round1/cuiro round1/cuiro round1 for client refreshes and alerts. [Local test](supabase/tests/journal_stress.py).

### 2026-12-11 — Measure return to app loading

Reviewed [ContentView.swift](<prototype/round1/cuiro round1/cuiro round1/ContentView.swift>), CurioStore.swift and CurioCloud.swift in the same target. Compared two timed reads of hosted account, feed and interior RPCs through the existing test account. No outside assets. [Version](VERSION_HISTORY.md#2026-12-11--measure-return-to-app-loading).

### 2026-12-11 — Next step for returning to Curio

Used the owner’s report and the [earlier request timings](VERSION_HISTORY.md#2026-12-11--measure-return-to-app-loading). No external material was used. [Report](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--next-step-for-returning-to-curio).

### 2026-12-11 — Visible rail endpoint

Two owner screenshots showed the final print visible before the thumb reached the unlocked limit. No images copied. Used README.md, prototype/round1/cuiro round1/cuiro round1/JournalArt.swift, the Xcode project, scripts/check-journal-rail.sh and read-only devicectl build metadata. No external code or references.

### 2026-12-11 — Stay Curious and journal opening

Used the Supabase skill, [changelog](https://supabase.com/changelog.md), [observability guidance](https://supabase.com/docs/guides/observability) and [REST overview](https://supabase.com/docs/guides/api/rest) for client troubleshooting. Reviewed [ContentView.swift](<prototype/round1/cuiro round1/cuiro round1/ContentView.swift>), [CurioStore.swift](<prototype/round1/cuiro round1/cuiro round1/CurioStore.swift>), [CurioCloud.swift](<prototype/round1/cuiro round1/cuiro round1/CurioCloud.swift>), [ThreadViews.swift](<prototype/round1/cuiro round1/cuiro round1/ThreadViews.swift>) and the [typography guide](docs/design/Curio_Typography.md). Verified with synthetic feed responses and a local simulator fixture. [Version](VERSION_HISTORY.md#2026-12-11--stay-curious-and-journal-opening) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--stay-curious-and-journal-opening).

### 2026-12-11 — Three notebook examples

Used the Presentations skill, the [previous presentation assets](#2026-12-11--final-presentation-workflow), docs/design/journal-previews/index.html, resources/journal-shared/fonts/Caveat.ttf (OFL) and resources/journal-themes/ for paper, CocoMaterial rain and puddle, Didelta, Commons 125350637 and 125619694, and sitting-reading.svg. No new external assets.

### 2026-12-11 — Redesign the New Journal button

Used the [existing pencil icon and palette](docs/design/Curio_Ochre_Pencil_Icons.md), [Home view](<prototype/round1/cuiro round1/cuiro round1/ContentView.swift>) and [repository sample photographs](prototype/round1/ui/assets/) for the simulator layout review. The button uses the alpha channel of CurioPencilCreateNew. No external materials used. [Version](VERSION_HISTORY.md#2026-12-11--redesign-the-new-journal-button) · [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--redesign-the-new-journal-button).

### 2026-12-11 — Install build 21703

No external material. Used README.md, prototype/round1/cuiro round1/cuiro round1/ContentView.swift, scripts/check-journal-rail.sh, Xcode build output and devicectl installation, version and process checks for the [installation record](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--install-build-21703).

### 2026-12-11 — Shared photo layers

Used the Supabase skill with the [changelog](https://supabase.com/changelog.md) and [database functions guide](https://supabase.com/docs/guides/database/functions.md) to review RPC usage, and Supabase Postgres Best Practices 1.1.1 (MIT, lock-short-transactions) to review the existing transaction. Checked supabase/migrations/20261204142627_curio_phone_sync.sql and supabase/migrations/20261204050903_curio_initial.sql against CurioCloud.swift, CurioStore.swift and JournalArt.swift in the [app target](<prototype/round1/cuiro round1/cuiro round1/>). Adapted [journal_stress.py](supabase/tests/journal_stress.py) for a temporary local fixture. No external code or assets copied. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--shared-photo-layers)

### 2026-12-11 — Locate the Curio presentations

Used the local Curio_Final_v2.pptx and Curio_Notebooks.pptx files and the [presentation record](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--final-presentation-workflow). No external material used.

### 2026-12-11 — Purpose and four builds

Used the Presentations skill, Curio_Notebooks.pptx, supplied Photo 1.jpg as a home reference, [notebook studies](#2026-12-11--three-notebook-examples), docs/English/Match_Me_Concept_Proposal_EN.docx section 2, README.md and VERSION_HISTORY.md. Captures used prototype/round1/cuiro round1/cuiro round1/ SwiftUI sources at 36db22e, 87cbbde, dcc9612 and 03b26fa with shared assets and prototype/round1/ui/assets/ photos. No new external assets.

### 2026-12-11 — Behind the shared canvas

Used the Presentations and Supabase skills, the local Curio_Final_v2.pptx design, [initial schema](supabase/migrations/20261204050903_curio_initial.sql), [project history](VERSION_HISTORY.md), [conversation](docs/ai-dialogue/Curio_AI_Dialogue.md), Curio’s OchrePencil icons and December 11 tester avatars for the data model and examples. No new external assets.

### 2026-12-11 — Lessons for What I learned

Used the Presentations skill to inspect local Curio_Final_v2.pptx slides 8–11. Compared README.md, VERSION_HISTORY.md, docs/ai-dialogue/Curio_AI_Dialogue.md, docs/progress/Things_I_Learned_for_Next_Time.md, docs/progress/Curio_Round_2_Implementation_2026-12-03.md and CurioStore.swift for the reflection. No external material.

### 2026-12-11 — Step through journal layers

Compared [the earlier implementation](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/03b26fab5a659a5829b7ade5c57d41ca97cf8fd6) with JournalArt.swift, CurioStore.swift and CurioCloud.swift in the [native target](<prototype/round1/cuiro round1/cuiro round1/>). Used scripts/check-journal-rail.sh as the model for [layer checks](scripts/check-journal-layers.sh). Reviewed Supabase and Supabase Postgres Best Practices skills for verification, supabase/migrations/20261204050903_curio_initial.sql and 20261204142627_curio_phone_sync.sql for ordering and ownership, and [journal_stress.py](supabase/tests/journal_stress.py) for isolated database fixtures. No external code or assets added. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--step-through-journal-layers)

### 2026-12-11 — Following behavior review

Used the Supabase skill for backend review. No external material. Internal evidence included README.md, ContentView.swift, CurioStore.swift, CurioCloud.swift and ThreadViews.swift under prototype/round1/cuiro round1/cuiro round1, and the initial, phone_sync and following SQL migrations in supabase/migrations. Compared the 21703 baseline with current follow-related code.

### 2026-12-11 — Follower clarification

Same internal [Following review evidence](#2026-12-11--following-behavior-review), especially ContentView.swift and the curio.follows table. No external material.

### 2026-12-11 — Install build 21704

Used [the layer implementation](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/0cbb0d6), [layer checks](scripts/check-journal-layers.sh), [rail checks](scripts/check-journal-rail.sh), Xcode build output, codesign, plutil and devicectl installation, launch, version and process results. No external materials. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--install-build-21704)

### 2026-12-11 — Curio investor questions

Used [Sequoia Capital’s pitch guide](https://sequoiacap.com/article/writing-a-business-plan) for investor questions, the local Curio_Final_v2.pptx for current coverage and [README](README.md) for interaction rules and verification limits.

### 2026-12-11 — Switch tester accounts

Used the Supabase skill, [changelog](https://supabase.com/changelog.md), [password authentication](https://supabase.com/docs/guides/auth/passwords) and [sessions](https://supabase.com/docs/guides/auth/sessions) for password sign-in and local session handling. The owner’s screenshot informed placement. Checked [tester provisioning](VERSION_HISTORY.md#2026-12-11--provision-ten-cartoon-testers), the private roster locally for count and exclusion checks, [native sources](<prototype/round1/cuiro round1/cuiro round1/>), and [profile RPC](supabase/migrations/20261206160000_curio_account_profile.sql). Used Xcode, devicectl, bundle scans and an isolated Swift mock. No secrets or external assets added. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--switch-tester-accounts)

### 2026-12-11 — Everyday joy and four interface changes

Used the Presentations and ImageGen skills, local Curio_Final_v2.pptx and Curio_Final_Report.pptx (lemon and staged screens), [November 19 screenshots](prototype/round1/cuiro%20round1/docs/progress/screenshots/) for the live thread, Discover and publishing form, README.md and VERSION_HISTORY.md. OpenAI ImageGen used the original yellow journal to illustrate seven contributions. No new third-party assets.

### 2026-12-11 — Journal opening date and status

Internal evidence only. Used [the publish transaction](supabase/migrations/20261204050903_curio_initial.sql) to verify the founding timestamp, CurioStore.swift, JournalArt.swift and PolaroidComponents.swift in the [SwiftUI target](<prototype/round1/cuiro round1/cuiro round1/>) for timing and presentation, and [layer](scripts/check-journal-layers.sh) and [rail](scripts/check-journal-rail.sh) regressions. Xcode, a temporary Swift date harness, SwiftUI ImageRenderer with local demo data, and devicectl supplied the [archive evidence](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--journal-opening-date-and-status). Earlier builds use the linked version records. No external materials used. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--journal-opening-date-and-status)

### 2026-12-11 — Active deadline colors

Used the two owner screenshots, the [December 4 color decision](VERSION_HISTORY.md#2026-12-04--use-pencil-brown-for-deadline-frames), [horizontal strip introduction](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/dcc9612f805a9424f6367d2fff481508f9641f74), and ContentView.swift, CurioStore.swift and PolaroidComponents.swift in the [native target](<prototype/round1/cuiro round1/cuiro round1/>). The [simulator comparison](docs/progress/images/active-deadline-21708.png) uses [repository samples 1–3](prototype/round1/ui/assets/). Xcode and devicectl verified installation and launch. No external materials used. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--active-deadline-colors)

### 2026-12-11 — One-tap tester access

Used the owner’s device-specific approval, the private local tester roster, the [existing switcher](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/5614b54), CurioCloud.swift, CurioStore.swift and ContentView.swift in the [app target](<prototype/round1/cuiro round1/cuiro round1/>), and devicectl before/after file and process checks. The roster and identifiers are excluded from Git. No external materials added. [Dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md#2026-12-11--one-tap-tester-access)

### 2026-12-11 — Replace next steps and review purpose

Used both supplied screenshots, the Presentations skill, local Curio_Final_Report.pptx slide 11, Curio_Final_v2.pptx slides 2 and 11, and docs/English/Match_Me_Concept_Proposal_EN.docx sections 1–2. No external content.

### 2026-12-11 — Explain the value of Curio to a new audience

Used the owner's clarification and the wording on local Curio_Final_v2.pptx slide 2. No external material.

### 2026-12-11 — Curio thesis and opening hook

Used local Curio_Final_v2.pptx slide 2, the owner's explanation of information overload, the approved thesis in this conversation and the Presentations skill. No new external material.

### 2026-12-11 — Audit main documentation and file coverage

Used the Supabase skill for the documentation review and [GitHub branch refs](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/branches) for version scope. Compared AGENTS.md, README.md, VERSION_HISTORY.md, supabase/README.md, docs/design/, docs/testing/, docs/progress/, the main Xcode project, ContentView.swift, CurioStore.swift, JournalArt.swift and the two experimental branch READMEs. Verified first-round changes with Git and inventory coverage with git ls-files. No external code or assets used.

### 2026-12-11 — Final PowerPoint on main

Copied [Curio_Final_13.pptx](Curio_Final_13.pptx) unchanged from the approved local presentation. Its sources appear in the notes and appendix. See the [preview and lessons record](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/commit/2dce1aa83578ab0db0e256d4b131501b61180eb7). No new external material.

### 2026-12-11 — Five tester journals

Used the Supabase skill, existing synthetic tester fixtures and their illustrated JPEGs, supabase/tests/phone_sync.py, CurioCloud.swift, JournalTheme.swift, JournalArt.swift and JournalStickerPacks.json for authenticated publishes, joins and individual canvas edits. No external assets.
