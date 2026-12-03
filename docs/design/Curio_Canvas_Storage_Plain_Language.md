# Curio canvas storage concepts in plain language
Design explanation, not implementation/test evidence. Current prototype goal: real-time feeling while users add, move, rotate and (where permitted) remove OWN decorations. Owner choices govern permissions; optimization cannot silently change them.

## Separate element storage
Treat each sticker/photo/stroke as its own small record: element ID, owner ID, content/asset reference, permitted position/rotation, immutable accepted insertion order and revision. Moving one sticker updates it, not a flattened screenshot or the whole journal. Photos have fixed section anchors, not freely editable x/y.

## Asset reuse
One shared flower sticker artwork can serve many placements. Each placement references the flower and stores its own transform. Keep reusable artwork separate from immutable user-specific finished text-sticker content. Moving a finalized text sticker does not create another image. Asset reuse is independent of who may edit a placement.

## Load by visible portion
A journal extends downward; fetch/decode near-visible contribution sections plus a prefetch margin, recycle offscreen views and cache small previews. Scrolling must look continuous, not require a manual Next page. Cross-section decorations need bounds/anchors so loading by viewport does not drop visible overlaps.

## Coalesced autosave
On the user's device the gesture renders immediately. Save latest position in small batches while moving and flush on gesture end; do not send redundant intermediate points or rewrite binary media. Other people receive near-real-time accepted/coalesced updates; no zero-latency guarantee. Exact interval is a measured implementation setting, not an approved arbitrary delay.
Never wait until archive or require manual Save for every move. Text drafts may autosave privately; owner chooses Done to publish immutable sticker content. Keep pending/saved/failed states truthful. Revision/order protection must prevent old acknowledgements rolling back newer state.

## Technical protection
Validate permitted object owner/action, text/media size, valid coordinates/rotation, plausible stroke data and request shape. Protect against malformed data/unbounded automated writes; do not add unexplained per-person decoration quotas. Resource thresholds remain decisions or test-derived parameters.
Stable creation sequence controls overlap. UpdatedAt/position change must not alter paint order. User sees no layer panel.
Owner-only edits simplify conflicts but same account on two devices can still conflict. Use revisions/request IDs and save reconciliation.
The initial nine-person prototype need not implement a professional collaboration engine, but basic correct identity, ownership, deadlines, save feedback and reasonable image handling must work from the beginning.

## Storage and UI are not the same
No need for a big flattened image on every edit. Keep editable layout metadata plus original photo/reusable assets; render an archive export from accepted state at freeze.
A long scroll UI is not permission to store infinite elements in a single record or keep every drag sample forever.
This explanation adds no SDK-version claims and no executed stress tests.
