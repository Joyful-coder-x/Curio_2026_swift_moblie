# Curio product and implementation checkpoint — 2026-12-03
Reviewed repository main at dd9070948c2f6600eebe8906bae7830e62c79573. Documentation update only; no build, simulator, device, database or stress tests were run in this task.

## Latest implementation evidence (separate from new product direction)
The newest inspected commit is “Fix sender-aware chat bubble alignment.” The repository's [December 2 test report](../testing/results/2026-12-02/Curio_AI_Test_Results.md) records Xcode 27/iPhone 17 Simulator build/install/launch and a focused sender-aware bubble source/build fix. It reports 8 PASS, 10 KNOWN GAP, 9 BLOCKED and all 9 local stress cases BLOCKED. Some PASS entries are source inspection, not UI execution. These are prior reported results, not rerun here.
Do not keep repeating the older statement that no tests/checks have occurred. Native XCTest target was still reported absent. No evidence here establishes Firebase end-to-end acceptance.

## Product direction now confirmed
Curio remains photo-led, but becomes a template-based collaborative journal with freeform text boxes, doodles and style-matching sticker/line/color elements. Creator selects one of three initial templates with prompt/photo. Photos follow left-to-right chronological acceptance ordering; no mandatory nine-grid. Accepted original photo content immutable; decorative presentation separate. Noncontributors see creator-centered styled invitation cover. Standalone chat is removed from FUTURE design. Server acceptance decides deadlines; countdown warning requested.
See [decision specification](../design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) for precise scope and ambiguity.

## Not implemented / not decided
- No canvas editor/template kit or element persistence is implemented by this update.
- Old chat bubble work is valid old-flow history, not evidence the new writing canvas is complete.
- Joining throughout 12h versus a separate join phase (example 1h) then decoration phase (example 5–6h) remains an explicit TODO. No reminder automation was requested.
- Page size/overflow, photo insertion reflow, editing ownership, undo, visitor interior rights, participant cap confirmation and resource safeguards remain OPEN.
- The previous nine-person cap is not the same as a nine-grid. Do not silently remove it.
- Uncapped layering is desired; physical unlimited bytes/writes/memory cannot be promised.

## Next sequence
1. Ask Q01–Q03 (page model, arrival behavior, edit ownership) from the decision specification.
2. Revisit timing TODO before finalizing lifecycle and auto-layout; show alternative state diagrams/mockups only after timing preference is clearer.
3. Choose three comparable template directions; lock down style/font/asset licenses.
4. Implement a LOCAL canvas spike behind explicit demo configuration, retaining current runnable app/history.
5. Test photo anchors, text/doodle/sticker behavior, selection and undo before adapting Firebase schema/permissions.
6. Re-scope old tests: camera/crop/input/navigation robustness still relevant; old chat/centered-nine-grid acceptance is historical; use J01–J12 for new requirements.

Research: [co-editing comparison](../research/Curio_Coediting_Research_2026-12-03.md).
