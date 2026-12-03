# Curio collaborative journal — owner decisions, 2026-12-03
Status: product direction recorded, NOT implemented. Scope only Joyful-coder-x/Curio_2026_swift_moblie.
This document supersedes conflicting old design/round-one requirements for FUTURE collaborative-journal work. Old code, screenshots, test passes and dialogue remain historical. Do not claim the existing app is a canvas editor.

## Confirmed by the owner
| ID | Decision | Meaning |
| --- | --- | --- |
| C01 | Photo remains the entry medium | Creator posts a photo + prompt + one journal style. A contribution photo remains the participation gateway |
| C02 | Timeline/template order | Photos follow template placement in chronological order left-to-right, earlier first. Use server acceptance ordering with a stable tie-break. Exact page overflow/reflow remains Q01/Q02 |
| C03 | Drop mandatory nine-grid | Do not preserve 3x3, fifth-cell centering or nine-slot layout as future canvas requirements. This does NOT silently remove the previous nine-person membership cap |
| C04 | Immutable accepted photo content | After final accepted upload, underlying photo content cannot be replaced/edited through normal author actions. Decorative presentation is separate |
| C05 | Editable presentation | Add borders, stickers, marks and drawings around/on photos without changing the immutable source asset. Who can modify whose presentation is OPEN |
| C06 | Visitor invitation cover | Noncontributors see creator photo centered, matching style frame and prompt typography, clearly expressing theme/style. No old chat UI. Access to full journal remains OPEN, do not infer it from this cover |
| C07 | Freeform writing elements | Text boxes, little notes, doodles, stickers, lines and color blocks; writing may be conversation or independent expression. No imposed dialogue/reply structure |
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

## Questions requiring owner input (prioritized)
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

Defaults NOT approved: only-edit-own enforcement, per-person decoration quotas, real-time character merging, unlimited pages, visitor interior access, automatic filters, one-hour join period, global object locking.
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
Discuss Q01–Q03 first. Make a local canvas interaction spike with fixture photos and only necessary text/sticker/stroke controls after the owner answers editing scope. Keep current app runnable; do not overwrite existing chat/history data or silently deploy a new Firestore schema. This commit documents decisions/research, not canvas implementation.
