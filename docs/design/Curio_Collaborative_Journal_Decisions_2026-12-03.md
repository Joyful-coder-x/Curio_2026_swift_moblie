# Curio collaborative journal — owner decisions, 2026-12-03

**December 11 · main 2.17.** The [current workflow](../../README.md#how-a-shared-journal-works-on-main) uses Active (formerly Ongoing), public invitations and member-only journal interiors. Pre-rendered covers, export and account-deletion behavior below describe intended scope. The current client composes saved covers locally. Follower-only audiences are in the separate 2.18 preview.

Current scope: product decisions for the collaborative journal. Read the [native checkpoint](../progress/Curio_Round_2_Implementation_2026-12-03.md) for delivery and [version history](../../VERSION_HISTORY.md) for later changes.

## Latest owner decisions — Supabase and journal lifecycle

- Use explicitly named, synthetic tester accounts in the Supabase test environment. For an initial two-account fixture, tester1 follows all other test accounts and tester2 follows nobody.
- Joining and editing share one hour from server acceptance of publication. Offline users cannot edit. While open and online, authors may edit or delete their own completed text. Existing element ownership and accepted-photo pixel immutability remain the implementation baseline; the broad edit request did not enumerate changes to those constraints.
- At the deadline the journal becomes permanently read-only in-app. The creator and contributors retain access. Export is limited to PDF or image files, which can be shared externally. Account deletion leaves the journal photos and contributions intact; membership access and the preserved attribution model need implementation design.
- Proposed test rollout starts with fresh synthetic data and preserves existing files on-device. Confirm any exception for content the owner wants to keep in Supabase before writing an importer.

- Use a pre-rendered collage thumbnail for the member-facing journal cover, regenerated after each successful new contribution. Keep the visitor invitation cover scoped to the creator photo and prompt. Defer list pagination and segmented canvas loading to a later round. PDF as the single flattened archive master is a proposal pending approval and rendering verification.

The sections below preserve the earlier decision trail. The unified window, finalized-text editing and archive/export rules above supersede earlier open questions on those topics.

## Later owner feedback and current interpretation

- December 11 — The owner clarified that photos must reach any layer, including between two stickers. This supersedes the earlier December 11 edge-only interpretation. Photos and decorations share Back and Forward in Select. Each tap moves one visible layer. Photo centers remain locked. Implemented and tested with Swift fixtures and local database reads. Two-phone verification remains open.
- December 11 (superseded) — To let photos cover stickers and vice versa, shared journals now give the owner the same Back and Front actions as stickers. This supersedes the single-step rule for shared journals only. Position stays locked and the December 6 scaling rule still applies. Implemented and checked against local database fixtures. Physical device verification remains open.

- December 9 — The owner approved replacing the Inbox tab with one Discover home, a horizontal Ongoing strip for open member journals, a Following filter, and Mine in the top-right position. The bottom-right New Journal action is retained. This supersedes the earlier pending Inbox direction. Implemented on main with the previous Inbox version preserved separately.
- December 6, Round 2.13 — The sticker’s displayed center stays fixed during rotation, including after resizing or moving. This clarifies the existing center-rotation rule. Implemented and geometry-tested; physical gesture verification remains open.
- December 6, Round 2.13 — The owner restored fixed-center photo scaling so resizing never shifts the photo’s position. Each corner uses its distance to the image center to set the same proportional scale for all four corners. Rotation uses that same center. This supersedes Round 2.12 for photos. Stickers and other decorations support all four handles with a fixed opposite corner. Implemented and geometry-tested. Physical iPhone gesture verification remains open.
- Historical, December 6, Round 2.12 — The approved resize gesture supersedes the fixed-center scaling below. The owner can drag any of the four corner handles while the opposite corner stays fixed. The photo keeps its aspect ratio and existing angle as its center shifts with the resize. Direct photo dragging remains unavailable. Rotation still pivots around the current image center. Implemented and geometry-tested; iPhone gesture verification remains open.
- Historical fixed-center rule: Photo owners can scale and rotate an accepted photo around its fixed center. Original image content remains immutable. Later iPhone feedback requests the thin frame and contributor name strip. Earlier questions about whether scaling is allowed and the earlier frameless presentation are superseded.
- Use the full journal paper for new ink, shapes and stickers, including margins and gaps. The native implementation retains compatibility with earlier photo-relative marks. Behavior past the end of the current paper remains open.
- Earlier instructions explicitly locked insertion order. The later Slides request mentions “mabe front”; native code exposes explicit Front and Back actions. Ordinary move/resize is a separate operation. Keep this discrepancy visible until the owner settles manual reordering. Do not silently remove controls or treat “maybe” as final approval.
- Native editing includes deletion of owned decorations. The policy for deleting finalized text remains unresolved. Finalized notes have an explicit completion action; persistence of unfinished private drafts is a separate question.
- Three named native themes exist. The fourth concrete theme remains an external study. Export is requested; these records do not establish shipped image/PDF export.

## Earlier owner clarification — vertical journal and immutable sticker objects
This section supersedes conflicting earlier wording in this document.
- A single vertically scrolling journal grows downward as contributors join. Top: creator prompt and photo; then accepted photos in chronological order. Earlier “left-to-right” and multi-slide alternatives are superseded.
- Only an element's owner may edit its allowed presentation; creator has NO special editing privilege after publication. Overlaying another person's content with one's own decoration IS allowed; modifying their underlying object is not.
- Photo anchors are fixed: no horizontal/vertical dragging; owner may rotate and add frame/overlay decoration. No replacement, recrop, filters or pixel-content changes. Scaling has not been approved.
- Contributors, including the creator, can add freehand ink and solid-color square or rectangular decorations. The botanical sticker collection uses transparent, white-edged plant silhouettes with softly aged colors.
- Owners may resize their placed stickers, including finalized text stickers. Resizing preserves the artwork, text, style and original insertion order and auto-saves the instance scale.
- New decorations appear in insertion order. Owners can move a photo or decoration one layer per tap in both shared and local journals. Dragging or rotating an existing element preserves its layer order and creation time. Internal paint order determines overlaps.
- Noncontributors see ONLY styled invitation cover, not journal interior through the app. Contributors may save/share an image or PDF so an external recipient can view a read-only copy. Export does not grant in-app membership/edit rights.
- Nine contributors including creator; one photo each are confirmed.
- Text creation: choose a sticker style → compose → finish → immutable sticker content/style. It may then move, rotate or resize; no text/font/style replacement. Exact finalization affordance and autosave of unfinished draft are still to specify.
- Ordinary presentation changes auto-save; immediate responsive add/remove/move is desired for the prototype. Do not defer basic functionality until scale, and do not imply that coalescing saves means waiting until journal close.
- Inbox remains deferred. Separate join/edit windows remain the earlier explicit TODO; no new time values approved.
- Deletion is ambiguous: the owner asks for real-time add/remove generally, but has not explicitly settled whether a finalized text sticker or accepted photo can be deleted. Ask before implementing destructive deletion.
- Infinite scroll describes navigation/growth, not literally infinite bytes. With nine photos the photo spine is finite; growth from decorations/overflow still needs precise anchoring and extent rules.

### Questions recorded before the later feedback above
1. Can users delete their OWN finalized text/decorations, or only move/rotate? Accepted photo deletion remains prohibited under the existing immutable-photo rule unless explicitly changed.
2. Can decorations cross contribution sections freely and extend the journal length? Anchor to photo/section to avoid viewport-dependent positions.
3. Is text sticker “Done” an explicit button, and is unfinished typing private until that action? Auto-save can preserve drafts without publishing them.
4. Is photo scaling allowed? Sticker resizing is approved.
5. When is a journal template/style locked, and which exact three templates? No owner-only privilege may be inferred.
6. Export formats/quality and whether other contributors' photos/writings are always included; acknowledge that exported copies cannot be recalled.
7. Existing public/private/link/follow identity rules, technical resource protections, timing TODO and Inbox still need finalization.

### Additional acceptance cases (NOT RUN)
J13: ninth contributor appends downward without shifting existing contribution anchors/attached decoration; tenth cannot join.
J14: photo drag is disabled, rotation permitted to owner; no recrop/filter/content replacement.
J15: moving/rotating an old sticker preserves its current paint order; cross-user accepted ordering uses stable server sequence, not client wall-clock timestamps.
J16: creator cannot modify anyone else's element; own overlay may visually cover another person's content without mutating it.
J17: after Done, the wording and Paper/Tape/Label backing style stay fixed; the author can change typography and text or fill color, and move, rotate, or resize the text box. Cancelled/private drafts never appear as accepted stickers.
J18: nonmember cannot read interior records/media; contributor export yields read-only copy and grants no app rights.
J19: local gesture responds immediately; fake delayed save exposes pending/saved state and preserves latest placement, insertion order and unsaved draft.
J20: out-of-order save responses cannot replace a newer placement; final pending edit rejected at freeze is retained as draft with clear feedback.

## Confirmed by the owner
| ID | Decision | Meaning |
| --- | --- | --- |
| C01 | Photo remains the entry medium | Creator posts a photo + prompt + one journal style. A contribution photo remains the participation gateway |
| C02 | Timeline/template order | One downward-growing scroll journal: creator prompt/photo then earlier accepted photos above later ones. Use server acceptance ordering with a stable tie-break; no automatic reorder of existing anchors. |
| C03 | Drop mandatory nine-grid | Do not preserve 3x3, fifth-cell centering or nine-slot layout as future canvas requirements. This does NOT silently remove the previous nine-person membership cap |
| C04 | Immutable accepted photo content | After final accepted upload, underlying photo content cannot be replaced/edited through normal author actions. Decorative presentation is separate |
| C05 | Editable presentation | Add borders, stickers, marks and drawings around/on photos without changing the immutable source asset. Owners only; creator has no additional privilege. Photos rotate in place, never translate; no recrop/filter changes. |
| C06 | Visitor invitation cover | Noncontributors see creator photo centered, matching style frame and prompt typography, clearly expressing theme/style. No old chat UI. Noncontributors cannot view interior in-app. Contributors may share a read-only image/PDF externally. |
| C07 | Freeform writing elements | Text/doodle/sticker elements; text is composed in a selected sticker style, then finalized with fixed wording and backing style. Authors can adjust typography and colors and move, rotate, or resize their own text boxes. No imposed dialogue/reply structure. |
| C08 | Remove standalone chat | Canvas writing replaces the chat feature in future direction. Do not add a hidden chat/comments fallback without owner approval |
| C09 | Three initial templates | Begin with three style systems, exact palettes/type/assets TBD. Style-matching sticker/line/color kits provided by the app |
| C10 | Server acceptance time | Deadlines judged by server acceptance, not when the client started. Show countdown warning; owner suggested red emphasis near expiry |
| C11 | Uncapped layering intent | Owner wants free layering and asks technical consequences. No approved arbitrary per-user sticker/text cap. True unlimited resource use cannot be promised; safeguards/limits must be explicit decisions |

## Explicit deferred TODO — return to participation/editing windows
Do NOT choose now. Owner is undecided between:
A. Photos may join throughout a twelve-hour window while decoration continues.
B. Separate joining/photo period (example: one hour) from a later note/decoration period (example: five or six hours).
Reason to revisit: late photos may change balance/placement of existing decorated content; separated phases may be more enjoyable.
Examples are not approved durations. Do not implement one-hour/five-hour/six-hour defaults or change the existing 600-second test fixture until a timing decision is recorded.
Represent potential joinDeadline and editDeadline independently in a proposed model, but do not finalize behavior.
Return to this TODO before defining auto-reflow or implementing the lifecycle. This is a repository TODO, not a scheduled reminder.

## Earlier question inventory (historical; latest clarification above resolves Q01/Q03/Q04/Q06/Q07 and part of Q05/Q11/Q12)
Do not ask these resolved questions again. Q02 is now downward append; exact decoration anchors/extent remain open. Other unresolved items carry forward.
| ID | Ask | Why / recommendation (proposal only) |
| --- | --- | --- |
| Q01 | One fixed page, a long horizontal canvas, or ordered multiple pages like slides? | Determines coordinates, paging, loading/export and space for later photos. “Like slideshow” is not yet a page-count decision |
| Q02 | When a new photo arrives, append in a stable reserved slot/new page, or reflow older content? | Avoid moving someone's doodles unexpectedly; suggest append-only placement anchored to a page/photo |
| Q03 | Can a contributor move/resize/decorate/delete another person's elements? May the creator override? | Need edit permissions, erasing and object ownership policy |
| Q04 | Does “content immutable” allow photo rotation/crop/filter parameters, or only surrounding/on-top decorations? | Owner approved decorations; do not assume image recoloring or recropping approval |
| Q05 | May the author edit/delete their text/stickers/doodles before freeze? What does Undo affect? | Recommend undo own operations only with revision checks; not a global rewind |
| Q06 | Can noncontributors read the interior before/after freeze, or invitation cover only? | Cover is confirmed; interior visibility remains unknown for public/private viewers |
| Q07 | Keep previous nine contributors and one photo/person/thread? | Nine-grid removal is confirmed, membership/photo-count removal is not |
| Q08 | Are ordinary count limits hidden/absent but resource/rate protections acceptable? | Need limits on bytes, stroke complexity, writes, import size and abusive duplication without arbitrary creative quotas |
| Q09 | Which timing option and when should join vs editing close? | Explicitly deferred TODO above; decide before lifecycle implementation |
| Q10 | Can creator change template/style after others join? | Reflow/palette changes can invalidate collaborators' placements; propose lock after publication |
| Q11 | Do we preserve a static exported archive, structured editable-source snapshot, or both? Who sees/downloads it? | Recommend immutable structured freeze plus preview/export; no post-freeze edit without separate rule |
| Q12 | What constitutes publication of a doodle/text: every keystroke, pen-up, explicit Done, or debounced autosave? | Pending/offline/expiry UX must distinguish local draft and server-accepted change |
| Q13 | How should Inbox work now that chat is removed? | Recommend invitation/activity entries opening the journal; owner has not settled old invitation-vs-member-activity conflict |
| Q14 | Which three template directions, fonts, sticker kit and strength of texture? | Agree representative five-screen mockups before asset implementation |

Current resolved: only-edit-own, creator has no extra privilege, visitor cover-only, nine contributors/one photo, vertical appended photo spine. NOT approved: arbitrary creative quotas, literal unlimited resources, simultaneous character merging, auto filters, one-hour join schedule, global object locks, deletion of finalized content or photo scaling.
Existing rules not changed by this message remain provisional carry-forward: public/private follower/link access, one publication/UTC day, accepted-photo membership, nine contributors, one photo/person. Confirm against Q06/Q07 and timing TODO before reusing old backend tests.

## Technical interpretation of uncapped layering (design proposal)
- Shared sticker artwork exists once in an asset catalog or Storage; each placed instance stores stickerID, pageID, ownerID, x/y, scale, rotation, z-order, revision and timestamps. Do not upload a new sticker PNG per movement.
- Original photo is immutable binary media in Storage; Firestore holds references and transforms/decoration elements. Do not store JPEG/base64 or the whole canvas in one document.
- Give elements stable IDs and separate records/subcollections. A document has a 1 MiB limit; subcollections permit growth but not infinite performance/cost.
- Doodle strokes store vectors/points in bounded chunks or Storage blobs, not one database write per pointer sample. Normalize coordinates to page dimensions.
- Keep transient drag/pencil preview local; publish coalesced meaningful updates. Presence is ephemeral and should not create permanent history per cursor movement.
- Separate latest state, bounded replay/undo data and archive snapshots. History/compaction policy TBD; never delete accepted photo content as incidental cleanup.
- Paginate/viewport-load, cache and thumbnail photos; do not decode all original images and all strokes at once.
- Use revision checks and authenticated per-element write ownership/leases as selected after Q03. Handle deletion/move races and stale reconnect edits explicitly.
- On freeze, reject late operations server-side even if snapshot rendering has not finished. Preserve rejected local draft and explain failure; retain a versioned accepted snapshot.
- No database stress tests executed or added by this documentation task. A finite technical safety envelope and measurements will be required before promising scale.

## New acceptance cases to define before implementation (NOT RUN)
J01: same acceptance sequence/template version gives same page/photo order on two devices.
J02: visitor cover has creator center, correct border/font, no chat; interior follows the separately approved policy.
J03: replacing accepted source media rejected while approved decorative edits succeed.
J04: text boxes/doodles/stickers/lines/color blocks work without forcing reply relationships or independent chat.
J05: concurrent edits to distinct elements preserved; same-object move/delete/text conflicts have defined non-silent outcomes.
J06: new photo placement does not orphan photo-anchored notes; page overflow follows approved Q01/Q02.
J07: acceptance just before/at/after join/edit deadlines follows chosen boundary; red warning also uses accessible text, not color alone.
J08: freeze rejects edits, snapshot is consistent across viewers, reconnect preserves unsent work as draft.
J09: Undo cannot erase someone else's later unrelated work.
J10: long local element/doodle runs remain bounded in memory; network/write-rate protection is separate future backend verification.
J11: template background/main photo cannot be unintentionally selected or overwritten, according to Q03 policy.
J12: cancelled/late uploads cannot create invisible memberships or empty placeholders.

## Next deliverable
Use the Remaining questions to ask next above; do not repeat resolved Q01–Q03. Make a local canvas interaction spike with fixture photos and only necessary text/sticker/stroke controls after the owner answers editing scope. Keep current app runnable; do not overwrite existing chat/history data or silently deploy a new Firestore schema. This commit documents decisions/research, not canvas implementation.


### 2026-12-04 — Round 2 interaction-test baseline

For this round of interaction testing, a journal stays open for one hour from publication. Participants can join and decorate during that same window. The longer session gives testers time to respond to one another and revisit the page. The earlier 12-hour concept, 10-minute demo override and proposed split windows remain part of the design history. Supabase is the selected backend for this stage, replacing the earlier Firebase plan. The hosted test migration enforces one hour. At the reviewed revision the native demo still uses 600 seconds and local JSON; Swift integration and a two-phone test remain outstanding.
