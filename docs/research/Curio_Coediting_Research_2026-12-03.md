# Curio co-editing research — 2026-12-03
Research method: official help/documentation review, not hands-on multi-account product testing. “Best” below means fit for Curio's described experience, not a universal product ranking. “Canvas” interpreted as Canva for this comparison; confirm if another tool was intended. No claims about proprietary CRDT/OT internals are made.

| Product | Documented observable behavior | Curio takeaway (our recommendation) |
| --- | --- | --- |
| Canva | Owner/share controls distinguish view/comment/edit. Real-time collaborators and cursors may be visible in the design | Best reference for template + decorative element interaction; separate viewing from editing; show activity without forcing conversation |
| Google Slides | Multiple editors, slide/page context, desktop live pointers and collaborator-following; version history supports inspection/restoration | Best structural reference for pages plus text boxes, image and shape elements; mobile Curio needs touch selection/zoom, not desktop cursor UI copied verbatim |
| Photoshop | Traditional Invite to Edit can be asynchronous. Creative collaboration is documented as public beta on desktop Beta/web, with presence at layers and history, feature limitations | Borrow layer ownership/activity and non-destructive content/presentation separation; not a reason to implement professional pixel editing |

## Research findings vs implementation proposals
Documented: presence indicators reveal who is working and sometimes what layer/object/page they are working on. They help coordination; they are NOT evidence that a product prevents every conflict or uses a particular algorithm.
Documented: role permissions and history/recovery are major parts of collaboration, not just live content updates.
Not established by reviewed pages: exact same-object collision algorithm, multi-user undo internals or mobile feature parity. Verify these in a hands-on trial before claiming equivalence.

Proposal for Curio:
1. Template-owned photo sequence separate from freeform decoration elements.
2. Immutable asset references; small editable objects with stable IDs/page anchors.
3. Decide object ownership first. If all editors may modify the same object, consider short renewable object-edit leases plus revisions and an expiry/reconnect recovery path. This is a proposed design, not a claimed Canva/Adobe implementation.
4. First version can reserve a text box while typing instead of promising Google-Docs-quality simultaneous character editing. Choose that deliberately; do not silently overwrite a collaborator's text using last-write-wins.
5. Per-user undo acts on own operations with conflict checks. A global version restore affects everyone and must not be exposed as casual personal Undo.
6. Presence/“editing” badges, saved/pending state and clear “expired / local draft not accepted” feedback.
7. Freeze the accepted logical document at server deadline; generate exports from that version. Store original data and a renderable snapshot, not screenshots as the only source of truth.

## Focused hands-on comparison worksheet (NOT RUN)
- Two editors select/move the SAME image: what does each see, which movement wins, what feedback appears?
- One editor deletes an object while another types/moves it: is work preserved, blocked, or lost?
- Editor A adds a sticker, B changes another: what does A's Undo undo?
- One editor offline then reconnects: are conflicts/pending writes visible?
- Does locking mean “cannot accidentally select”, “only owner can change”, or both? Do not conflate these.
- On phone, try selecting stacked objects, zooming, keyboard entry and drawing; document touch friction.
- Restore a prior version: does it replace everyone’s work or create a separate copy?
Record exact product/platform/version and outcome. No competitor test is marked passed in this review.

## Storage question: how fast does it grow?
Illustrative estimate only, not a benchmark:
- 9 photos × 1 MB = about 9 MB of binary media per journal (actual uploads vary).
- 1000 placed sticker records × 0.5–2 KB = about 0.5–2 MB before record/index overhead, excluding the shared sticker artwork.
- 100 strokes × 200 points × 16 bytes = about 0.32 MB of coordinate payload before serialization/metadata.
- 9 users dragging at 20 saved updates/sec would create 180 writes/sec; at 2 saved updates/sec it is 18. These are workload arithmetic, not Firestore safe-capacity promises.
- Listeners may deliver each update to several clients; history, indexes, thumbnails and archive exports add cost.
Conclusion: decorative sticker INSTANCES need not dominate photo bytes. Dense vector strokes, unbounded history, per-frame writes, listener traffic and rendering memory can become bottlenecks first. A single-document canvas also hits Firestore's document limit. “No creative count cap” is a product choice; literal unlimited storage/traffic is not achievable.

## Official references checked
- Canva permissions: https://www.canva.com/help/set-sharing-permissions-canva/
- Canva collaboration: https://www.canva.com/design-school/resources/sharing-collaborating-and-downloading/
- Google Slides sharing: https://support.google.com/a/users/answer/9310270
- Google Slides pointers (desktop): https://support.google.com/docs/answer/13853477
- Google Slides following: https://support.google.com/docs/answer/12815819
- Google version history: https://support.google.com/docs/answer/190843
- Photoshop Creative collaboration: https://helpx.adobe.com/photoshop/desktop/share-and-collaborate/collaborate-and-edit/use-creative-collaboration-to-co-edit-documents.html
- Photoshop traditional asynchronous collaboration: https://helpx.adobe.com/sg/photoshop/using/invite-to-edit-cloud-documents.html
- Firestore document quotas: https://firebase.google.com/docs/firestore/quotas
- Firestore contention/write guidance: https://firebase.google.com/docs/firestore/best-practices
- Firestore billing: https://firebase.google.com/docs/firestore/pricing
