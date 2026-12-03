# Curio — style and Firebase decision worksheet

> December 3 update: use the [collaborative-journal decision record](../design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) for current confirmed rules and Q01–Q14. Earlier requirements to preserve independent chat, centered contributor photos and nine-grid are superseded. Keep this table as history/background; do not ask already answered questions as if unanswered. D11 (chat timeline) is replaced by freeform canvas, F12 (chat history) needs canvas-view rights, F13 server acceptance is confirmed, and D10 nine-grid placeholders no longer constrain the design. Joining/editing windows remain a TODO, not an approved schedule.
Based on main 6e4ca647cd1fed7e017fa470209c8b8e7f3ad585, reviewed 2026-12-02. ONLY Curio.
Status of every unanswered question: OPEN. Recommendations below are proposals, not owner approvals.
Work one question at a time. Record: answer / rationale / source / date / impacted files / acceptance test / OPEN or DECIDED. Do not recreate a broad app concept: retain the photo invitation → contribution → conversation → shared journal structure.

## Order
1. Verify current local flow using the two test lists.
2. Resolve F01–F08 before finalizing storage/permissions.
3. Compare styles using the SAME real/sample photos, prompts and states while backend work proceeds independently.
4. Resolve remaining questions, implement smallest real two-client exchange, then expand acceptance. Never deploy starter functions unchanged.

## Existing rules to preserve unless explicitly changed
Nine contributors including creator; one accepted photo/person/thread; accepted photos immutable; round-one 600 seconds (normal product twelve hours); full prevents joining but does not end chat early; expiry retains member-only history; follower/viewer/contributor rights separate; own photo cell five in saved nine-grid. Public goes to other testers; private is accessible via follow/link under finalized rules. These are product requirements, not verified backend behavior.

## A. Style choices
| ID | Question to answer | Compare / output |
| --- | --- | --- |
| D01 | What specifically feels wrong: too website-like, too retro, too dark, too crowded, plain symbols, typography or spacing? | Name three disliked elements with current screenshots; do not just say “more premium” |
| D02 | Which two adjectives should lead: calm/curious/playful/intimate/editorial/vintage/clean? Which two should be avoided? | One-sentence style brief |
| D03 | Keep one Polaroid frame per thread? How strong should its retro treatment be? | Same card: plain / subtle paper / strong instant-print |
| D04 | Keep plum as action/archive color and warm paper background, or change palette? | Compare two or three palettes with identical photos, text and states |
| D05 | Do live and archived cards need different paper colors? Is changing color with deadline useful or distracting? | Define open/full/near-expiry/saved state tokens |
| D06 | How dense should Discover be? Preserve two columns but compare card spacing and metadata hierarchy | 390pt and smaller/larger phone samples; no fixed-width clipping |
| D07 | Should Inbox look like a messaging list, photo-letter list or grouped thread activity? | Resolve meaning with F04; then choose layout, thumbnail and unread emphasis |
| D08 | Typography: native sans throughout or limited serif prompts? | Long prompt and large-text examples; preserve reading clarity |
| D09 | Which information belongs on card vs detail: author, capacity, time, audience, prompt? | Rank must-see / detail-only |
| D10 | What should blank live collage cells communicate? Stable palette colors, neutral placeholders or small vacancy markers? | Current colors are seeded preset colors, not dominant-photo sampling; decide whether extraction is actually desired |
| D11 | Should joined photos and chat interleave with left/right bubbles as previously requested? | Default recommendation: retain that direction; compare populated timeline |
| D12 | Which transitions/haptics add value? | Subtle confirmation and Reduce Motion fallback; no animation that blocks actions |
| D13 | What language(s) should UI use, and how concise should prompts/errors be? | Short action-focused copy; no AI-generated marketing prose |
| D14 | Can a new user identify create/join/close/archive without coaching? | Test with one classmate and revise unclear labels |

Style deliverable before full restyling: 2–3 comparable directions covering Discover, Inbox, photo confirm, thread and journal with identical content; owner selects a direction, then one token/component guide governs all screens. Preserve navigation/game structure unless a recorded decision changes it. Use Apple HIG for native behavior/accessibility; use photo-journal/messaging references for this app, not vocabulary-game mechanics.

## B. Firebase / product decisions that affect architecture
| ID | Question | Recommendation / why it matters |
| --- | --- | --- |
| F01 | Is the next milestone emulator-only two simulators, online development Firebase, or both? | Start two independent emulator clients; later explicit cloud/device gate; separate demo/emulator/cloud configs |
| F02 | Which real sign-in method is wanted for Curio? Are guests allowed, and can they publish/chat or only view? | Do NOT inherit email/guest requirements from another app. A–J are fixture identities, not an auth decision |
| F03 | What makes someone a registered tester eligible for broadcast? | Define active roster, disabled users and creator exclusion; needed for delivery fan-out |
| F04 | Is Inbox incoming invitation delivery, contributor conversation activity, or two separate sections? | Source conflict: START_HERE broadcasts Inbox references; native filters to post-contribution activity. Define delivery vs activity vs unread separately |
| F05 | Private: does an existing follower gain view rights permanently, or only while following? What happens on unfollow? | Affects grant snapshot vs dynamic policy; never equate following with chat membership |
| F06 | Private share link: can it be forwarded, expired/revoked, redeemed repeatedly? Who can issue it? | Define token/grant lifecycle; bare thread ID must not grant private access |
| F07 | Does “one publication per day” mean UTC as current contract says? Any timezone change intended? | Keep UTC unless changed; record quota across retries/deleted/failed drafts |
| F08 | When are upload, photo acceptance, membership and capacity committed? | Prepare upload → upload bytes → server validation/acceptance transaction; only accepted photo consumes slot |
| F09 | What JPEG dimensions/byte limit and original retention? | Current crop exports 1200x1200 quality .82; choose thumbnail/full image, EXIF/location policy, limits and compression |
| F10 | How long can drafts/pending uploads remain? What if app closes or user cancels? | Define local draft retention and orphan cleanup without deleting accepted photos |
| F11 | Can users delete account/content or report/block someone, given “permanent” photo promise? | Clarify prototype vs public release; do not make an absolute retention promise without exception policy |
| F12 | When is history visible to someone joining later? | Current local direction includes pre-join chat for accepted members; confirm retention/read rights |
| F13 | What happens if last-slot submission starts before deadline but arrives after it? | Recommend server acceptance time decides; preserve draft and explain rejection |
| F14 | What does a lost acknowledgement/retry return? | Stable logical request ID + replay receipt; different payload reuse rejected; no double slot/quota/message |
| F15 | What happens when thread expires while open/backgrounded? | Server-authoritative deadline, client refresh on timer/foreground; route remains same thread ID |
| F16 | Do we need push notifications now, or only in-app real-time activity? | Round-one prioritize foreground updates; delivery records do not equal APNs notifications |
| F17 | Offline: allow reading cache, composing drafts, queueing submissions or reject final send until online? | Explicit pending/confirmed distinction; don't promise slot reservation offline |
| F18 | Which project/region, billing plan and budget is acceptable? | Functions/Storage deployment may need billing; verify current official docs before setup; no billing activation without owner decision |
| F19 | What is retained after account switch/logout/relaunch? | Cancel old subscriptions, clear private UI/cache as needed, prevent stale photos/chat and lost drafts |
| F20 | How will we identify dev-only controls and ensure they cannot appear in release? | A–J, clock advance/reset, symbolic samples behind explicit demo/debug configuration |

## AI implementation preparation (not more product questions)
- Inventory CurioStore dependencies; introduce repository protocols and fake/emulator/cloud adapters. Keep views independent of network SDK calls.
- Finish and test backend invariants: publish daily quota, asset ownership/type/generation validation, private grants, stable replay keys, server clock, max nine and one/photo/user, read permissions, delivery fan-out.
- Current functions have assetId fallback “demo” and incomplete access checks. They are starters, not a ready backend.
- Use typed schema for users/follows, threads/contributions, messages, deliveries, viewer grants, share tokens, pending assets, request receipts and daily quotas. Decide paths only after F04–F08.
- Define non-database tests separately from future Emulator/rules/two-client backend tests. This request excludes database STRESS testing, not the need for later backend correctness tests.
- Decide evidence for each milestone BEFORE implementation: build result, simulator walkthrough, backend acceptance, real-phone check. Do not substitute one for another.

## Decision card (copy for each question)
Question ID:
Owner answer:
AI recommendation considered:
Reason:
Affected UI / models / rules / data:
Acceptance test:
Status / date:
Next dependent question:

## Research starting points
Inspect repository first: prototype/round1/START_HERE.md, README.md, UI_INVENTORY.md, FIREBASE_SETUP.md; docs/design/Curio_Visual_Guide.md; native Swift files and functions/index.js.
Then official sources (recheck live setup requirements when implementing):
- Apple design/accessibility: https://developer.apple.com/design/human-interface-guidelines
- PhotosPicker: https://developer.apple.com/documentation/photosui/photospicker
- XCTest/UI tests: https://developer.apple.com/documentation/xctest
- Firebase Apple setup: https://firebase.google.com/docs/ios/setup
- Emulator Suite: https://firebase.google.com/docs/emulator-suite
- Auth providers: https://firebase.google.com/docs/auth/ios/start
- Firestore modeling/transactions: https://firebase.google.com/docs/firestore/data-model and https://firebase.google.com/docs/firestore/manage-data/transactions
- Whole-document access: https://firebase.google.com/docs/firestore/security/rules-fields
- Storage rules: https://firebase.google.com/docs/storage/security
- Callable backend: https://firebase.google.com/docs/functions/callable
- Functions deployment/billing: https://firebase.google.com/docs/functions/get-started
Record answers, not a pile of unrelated tutorials. No questionnaire answer is assumed approved.
