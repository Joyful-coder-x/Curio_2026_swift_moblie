# Curio

## Current product direction — December 3, 2026

Curio is evolving into a photo-entry, template-based collaborative journal: chronological photos, freeform text/doodles and style-matching decorations, frozen at a server-enforced deadline. Three templates are approved as the starting scope. Standalone chat and mandatory nine-grid layout are superseded for future work. The joining/editing phase duration, page model and collaboration permissions remain open.

- [Confirmed rules, timing TODO and implementation questions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md)
- [Current product/implementation progress](docs/progress/Curio_Product_Checkpoint_2026-12-03.md)
- [Canva / Slides / Photoshop research and storage analysis](docs/research/Curio_Coediting_Research_2026-12-03.md)

**Implementation distinction:** the runnable Round One prototype below still contains the older local chat/photo-journal workflow. This documentation update does not implement the new canvas. Earlier chat/nine-grid requirements below are historical wherever they conflict with the December 3 decision record.

## Earlier Round One reference and implementation

[Color palette and iOS dimensions](docs/design/Curio_Visual_Guide.md) · [Current Discover preview](prototype/round1/ui/Discover.jpg) · [Page decisions and open questions](prototype/round1/UI_INVENTORY.md) · [AI dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md)

[Start here to build the four-screen prototype](prototype/round1/START_HERE.md) · [View the four screens](prototype/round1/ui/Four_Screens.jpg)

**Round-one test override.** Use a 10-minute deadline, at least ten accounts, public delivery to all other testers and private access through following or a valid invitation link. Each thread still has nine places including its creator. The normal duration is 12 hours. [Test configuration](prototype/round1/README.md#test-configuration-and-distribution)

An iOS app concept for noticing everyday discoveries through photo invitations, individual photo letters and a shared journal. Swift and SwiftUI are the intended implementation tools.

## Proposal

- [English — original concept proposal](docs/English/Match_Me_Concept_Proposal_EN.docx)
- [Chinese / 中文 — 原始概念提案](docs/Chinese/Match_Me_Concept_Proposal_ZH.docx)

The original documents retain the previous working name Match Me. The current name is **Curio**.

## Planned features

These are proposed features, not completed functionality. The first test focuses on one invitation → reply → journal exchange. Curio is the selected project. See the [current thread and journal rules](docs/design/Curio_Design_One_Pagers.md).

| Feature | What it does | Scope |
|---|---|---|
| Daily photo invitation | Create one invitation per day with a starting photo and a short question. | MVP; included in first flow test |
| Audience selection | Public photo threads; following affects suggestions. Group chat is limited to the creator and contributors. | MVP interface; delivery approach to confirm |
| Invitation detail | Show the question, creator, open/closed state and remaining reply spaces. | MVP; included in first flow test |
| Photo reply | Submit a photo with an optional short caption; whether captions are required remains an open decision. | MVP; included in first flow test |
| Reply capacity and closure | Count the creator plus up to eight others. At nine photos stop joins and suggestions; at 12 hours archive the thread and stop chat writes. | MVP |
| Incoming photo letters | Open individual responses and distinguish new from read letters. Live delivery requires a working backend; sample delivery may be used for testing. | MVP; included in first flow test |
| Shared journal | Show the prompt above a 3×3 cover, center the viewer’s own contribution, and link to contributors and the retained member-only chat. Published photos are immutable. | MVP; included in first flow test |
| Personal history | Find entries separately as created or joined. | MVP |
| Clear feedback states | Handle empty entries, full/closed invitations, unavailable photos and failed submissions. | MVP |
| Real multi-user exchange | Synchronize photos, replies, capacity and access across devices. | Technical feasibility decision; not yet implemented |
| Large-scale stranger distribution | Distribute invitations to strangers beyond a small test group. | Future extension |

## Plan and feasibility test

[Curio's four-week plan](docs/plans/Four_Week_Plan.md) is written in English, with all checkpoints before Friday class.

Before **Friday, November 20, 2026**, build and test a small Curio feasibility prototype in parallel with a separate Exercising Companion prototype. On November 20, compare findings with classmates and the professor and choose one project. Full implementation continues only for the selected project; the other is paused. If Curio is selected, a usable MVP is due before November 27, followed by two weeks of testing and refinement, with completion around December 20.

## First prototype

[Four-view workflow, Firebase storage contract, SQL reference and acceptance tests](prototype/round1/README.md)

## Backend assignment

[Firebase backend feasibility brief and acceptance tests](docs/backend/Firebase_Backend_Test_Brief.md) — proposed data model, callable APIs, permissions and a real multi-user exchange test; temporary business rules are explicit, with frontend and final rule design deferred.

## AI dialogue

[Curio dialogue record](docs/ai-dialogue/Curio_AI_Dialogue.md) preserves original user wording and summarizes assistant responses, including naming and the visual prototype request.

## Current status

A runnable SwiftUI Round One simulator app now lives in `prototype/round1/cuiro round1`. The current local demo includes a two-column Discover feed, shared adaptive Polaroid collages, Inbox rows, Mine filters, a settings-based A–J scenario-account switcher, square photo crop/review, local thread chat and personalized saved journals. The SwiftUI target builds and the documented simulator checks cover Following, scenario fixtures, dark saved frames and retained pre-join conversation history.

The app still uses in-memory fixtures. Firebase packages resolve, and emulator configuration, rules and callable-function starters are present, but Auth/Firestore/Storage/Functions are not yet connected end to end from the iOS repository. Private access, real cross-device synchronization, transaction-safe ninth-slot acceptance and server-enforced expiry therefore remain incomplete. See the [current UI audit](prototype/round1/cuiro%20round1/docs/progress/Curio_UI_Flow_Audit_2026-11-19.md) and [progress dialogue](prototype/round1/cuiro%20round1/docs/ai-dialogue/Curio_Progress_Dialogue.md).

Current work is exclusively Curio. Earlier alternative-project comparison text is historical and does not define the next steps.


## Current review and next decisions — December 2, 2026

Source baseline `6e4ca64`: [code/record checkpoint](docs/progress/Curio_Current_Checkpoint_2026-12-02.md). Current code uses in-memory fixtures, not an end-to-end Firebase service. The December 1 crop fix has historical simulator evidence; physical camera remains unverified.

- [AI / Simulator test list — no database stress](docs/testing/Curio_AI_NonDatabase_Test_List.md)
- [Owner physical iPhone and usability checks](docs/testing/Curio_User_iPhone_Test_List.md)
- [Style and Firebase decision questionnaire](docs/plans/Curio_Next_Decisions_Questionnaire.md)

These are test plans, not executed passes. The root dialogue contains the latest original instructions and the correction of the earlier wrong-project review.
