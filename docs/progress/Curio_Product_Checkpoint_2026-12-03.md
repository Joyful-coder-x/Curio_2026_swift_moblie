# Curio product and implementation checkpoint — 2026-12-03

Historical snapshot at the revision named below. For subsequent implementation, tests and pending work see [version history](../../VERSION_HISTORY.md).
Reviewed repository main at dd9070948c2f6600eebe8906bae7830e62c79573. Documentation update only; no build, simulator, device, database or stress tests were run in this task.

## Latest implementation evidence (separate from new product direction)
The newest inspected commit is “Fix sender-aware chat bubble alignment.” The repository's [December 2 test report](../testing/results/2026-12-02/Curio_AI_Test_Results.md) records Xcode 27/iPhone 17 Simulator build/install/launch and a focused sender-aware bubble source/build fix. It reports 8 PASS, 10 KNOWN GAP, 9 BLOCKED and all 9 local stress cases BLOCKED. Some PASS entries are source inspection, not UI execution. These are prior reported results, not rerun here.
Do not keep repeating the older statement that no tests/checks have occurred. Native XCTest target was still reported absent. No evidence here establishes Firebase end-to-end acceptance.

## Product direction now confirmed
Curio remains photo-led, but becomes a template-based collaborative journal with freeform text boxes, doodles and style-matching sticker/line/color elements. Creator selects one of three initial templates with prompt/photo. Photos now append top-to-bottom in a vertically scrolling journal; the newer clarification supersedes earlier left-to-right placement; no mandatory nine-grid. Accepted original photo content immutable; decorative presentation separate. Noncontributors see creator-centered styled invitation cover. Standalone chat is removed from FUTURE design. Server acceptance decides deadlines; countdown warning requested.
See [decision specification](../design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) for precise scope and ambiguity.

## Not implemented / not decided
- No canvas editor/template kit or element persistence is implemented by this update.
- Old chat bubble work is valid old-flow history, not evidence the new writing canvas is complete.
- Joining throughout 12h versus a separate join phase (example 1h) then decoration phase (example 5–6h) remains an explicit TODO. No reminder automation was requested.
- RESOLVED in follow-up: vertical growing journal; photo anchors fixed, owner rotation/border allowed; owner-only edits/no creator privilege; overlay permitted; stable insertion paint order; visitor cover-only; nine people/one photo; owners may resize stickers; text becomes immutable-content/style sticker after finalization. OPEN: deletion of finalized own decorations, precise decoration anchors/extent, photo scaling, private-draft finalization, template lock, export detail, undo and resource safeguards.
- The previous nine-person cap is not the same as a nine-grid. Do not silently remove it.
- Uncapped layering is desired; physical unlimited bytes/writes/memory cannot be promised.

## Next sequence
1. Use the latest Remaining questions in the decision specification; page model and ownership have been answered. Define deletion, draft finalization and cross-section anchoring next.
2. Revisit timing TODO before finalizing lifecycle and auto-layout; show alternative state diagrams/mockups only after timing preference is clearer.
3. Choose three comparable template directions; lock down style/font/asset licenses.
4. Implement a LOCAL canvas spike behind explicit demo configuration, retaining current runnable app/history.
5. Test photo anchors, text/doodle/sticker behavior, selection and undo before adapting Firebase schema/permissions.
6. Re-scope old tests: camera/crop/input/navigation robustness still relevant; old chat/centered-nine-grid acceptance is historical; use J01–J12 for new requirements.

Research: [co-editing comparison](../research/Curio_Coediting_Research_2026-12-03.md).


## Follow-up: vertical journal and object permissions
See the [latest decision record](../design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) and [plain-language storage explanation](../design/Curio_Canvas_Storage_Plain_Language.md). This is a product/documentation clarification only. No canvas implementation, server integration or new test run occurred. Inbox and lifecycle split remain TODOs. Real-time prototype functionality is the next goal; production-scale engineering is not a prerequisite, but basic correct saves/permissions are.

## Theme resource and preview checkpoint

The three style candidates now have bundled offline assets and draft appearance settings. The [theme packages](../../resources/journal-themes/) contain 38 everyday line drawings, 12 botanical plates and 31 doodles. Review the [sample interiors and asset sheets](../design/journal-previews/README.md) before approving the palettes, typography or paper treatment. The [implementation specification](../design/JOURNAL_THEME_IMPLEMENTATION.md) defines the independent five-layout and background controls. Browser and resource [checks](../design/journal-previews/validation-results.json) passed. Swift integration, simulator/device review and database work remain open.

## Local drawing prototype and botanical revision

Live member threads and archived member journals link to Journal canvas. Choose a photo slot, then use Draw for PencilKit, Square or Rectangle for a solid fill, or Sticker for a botanical cutout. The prototype saves ordered decorations to a local demo file. Expired journals expose read-only art. The original round-one invitation list is still an in-memory demo. Cross-device editing and Xcode/device validation are pending.

Botanical v2 uses wheat paper, faded olive foliage and warm ink. Its twelve transparent white-edged stickers are generated interpretations of the twelve source plates. The comparison sheet tests white outlines on dark paper. Inspect the [botanical review](../design/journal-previews/botanical-sticker-review.png).
