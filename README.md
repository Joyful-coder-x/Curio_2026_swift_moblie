# Curio

Curio is a collaborative photo journal for people who want to notice everyday moments of joy and stay connected. One person shares a photo and a question such as “What made you smile today?” Friends answer with photos and decorate the same page.

## Start here

- [Final presentation (PowerPoint, 13 slides)](Curio_Final_13.pptx)
- [Open the iPhone project](prototype/round1/cuiro%20round1/cuiro%20round1.xcodeproj) · [Swift source](prototype/round1/cuiro%20round1/cuiro%20round1/) · [Backend and local demo](supabase/README.md)
- [中文目录、全部文件用途和版本对照](docs/progress/Curio_Repository_Inventory_2026-12-09.md) · [Version evidence](VERSION_HISTORY.md) · [Project rules](AGENTS.md)
- [Product decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md) · [Device checks](docs/testing/Curio_User_iPhone_Test_List.md) · [Progress](docs/progress/Curio_Round_2_Implementation_2026-12-03.md)

**Main · 2.17** lives under the original `round1` path. The [2.18 preview](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/feature/followers) adds follower audiences and optional weather in a separate demo. The [startup experiment](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/experiment/bounded-startup-feed) tests pagination locally.

## How a shared journal works on main

1. Sign in and publish a photo, question and style. Publication starts one shared hour and fills the first of nine places.
2. Visitors see the invitation cover in Discover. Following filters invitations by creator. Each new member joins with one photo. At nine people, joining closes and members can keep decorating until the deadline.
3. Open Active to see the shared page. Online members can adjust their own photos and decorations. The app refreshes again three seconds after each refresh finishes.
4. At the deadline the page becomes read-only. Members find it in Mine under Saved journals. The app builds the cover from member photos. Server-rendered exports remain planned.

## Browser design studies

[Current interactive invitation layout](prototype/ui/index.html) · [Previous centered invitation](prototype/ui/past/centered-invitation/index.html) · [Archived Round One UI](prototype/ui/past/round1/index.html)

[Approved typography and Xcode instructions](docs/design/Curio_Typography.md)

## Current native app · December 11, 2026

For this round of interaction testing, a journal stays open for one hour from publication. Participants can join and decorate during that same window. The longer session gives testers time to respond to one another and revisit the page. The earlier 12-hour concept, 10-minute demo override and proposed split windows remain part of the design history. Supabase is the selected backend for this stage, replacing the earlier Firebase plan. The hosted test database enforces one hour. The connected iPhone build uses Supabase email and password sign-in for public invitations, photo joins and shared canvas edits. Hosted profile saves were verified on December 6 with a test display name and JPEG avatar. The local demo also gives new journals one hour. See the [backend setup and test scope](supabase/README.md). Physical two-phone acceptance remains outstanding.

In the cloud Debug build, open Mine → gear → Switch Account above Sign out to choose tester1 through tester10. On a provisioned test phone, selecting a saved tester signs in directly. On other devices, enter the chosen test account’s email and password on first use and select Sign in and remember. This saves the test login in the device-only Keychain. Anyone signed in to the Debug app on that device can then reuse it, even after Sign out. Use dedicated test accounts only. Return to your personal account through Sign out and normal email login. Release builds omit the tester menu.

The native invitation uses the photo-first layout and [three-layer UI hierarchy](docs/design/Curio_Visual_Guide.md#navigation-journal-content-and-current-action). Journal creators can select their prompt title and change only its color. Following search and follow/unfollow are implemented locally and in a tested Supabase migration. The Following migration was applied to the hosted test project on December 6. [December 6 verification](VERSION_HISTORY.md#2026-12-06--native-invitation-title-and-following)

The editor’s [nine-segment rail](docs/progress/Curio_Round_2_Implementation_2026-12-03.md#2026-12-11--nine-segment-journal-rail) unlocks one brown segment per photo. Gray segments show remaining capacity.

The journal editor locks each photo at its original center and supports resizing from all four corners. In Select, use Back or Forward to move your photo or decoration one layer per tap. Layer 1 is the bottom. Use the updated app on both phones to see intermediate positions. The photo icon selects it even when covered. Creation shows a three-step progress bar for Photo, Question, and Style. [Interaction checkpoint](VERSION_HISTORY.md#2026-12-06--lock-photo-centers-and-show-creation-progress)

The home screen opens with Stay Curious and a horizontal Active strip above Discover and Following. Mine is at top right. The brown New Journal button is at bottom right. [Home and journal opening update](VERSION_HISTORY.md#2026-12-11--stay-curious-and-journal-opening) [Current navigation](VERSION_HISTORY.md#2026-12-09--ship-the-ongoing-home-and-preserve-the-inbox-version) · [Previous Inbox version](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/legacy-inbox-round-2.13)

[Version checkpoints](VERSION_HISTORY.md#documented-project-checkpoints) · [Project lesson](docs/progress/Things_I_Learned_for_Next_Time.md)

## Historical material

The sections below preserve earlier plans, including Firebase, Inbox, ten-minute demos and twelve-hour sessions. Use the main rules above for current work.

## Native app snapshot before the December 4 decision

CURIO is a photo-led collaborative journal. The SwiftUI target under the Round One project directory now runs the Round Two journal. Members see a growing paper canvas; visitors see an invitation cover. Three native themes and local on-device saves are implemented. A fourth theme was explored in a browser prototype. Firebase cross-device sync and server-enforced expiry still require end-to-end verification. At this historical checkpoint, the final join/edit timing split and Inbox direction were still open.

[AI rules](AGENTS.md) · [Version history](VERSION_HISTORY.md) · [Reference register](SOURCES.md) · [Project dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md) · [Current implementation](docs/progress/Curio_Round_2_Implementation_2026-12-03.md) · [Product decisions](docs/design/Curio_Collaborative_Journal_Decisions_2026-12-03.md)

## Earlier Round One reference and implementation

[Color palette and iOS dimensions](docs/design/Curio_Visual_Guide.md) · [Current Discover preview](prototype/round1/ui/Discover.jpg) · [Page decisions and open questions](prototype/round1/UI_INVENTORY.md) · [AI dialogue](docs/ai-dialogue/Curio_AI_Dialogue.md)

[Start here to build the four-screen prototype](prototype/round1/START_HERE.md) · [View the four screens](prototype/round1/ui/Four_Screens.jpg)

**Historical Round One test override.** Used a 10-minute deadline, at least ten accounts, public delivery to all other testers and private access through following or a valid invitation link. Each thread still has nine places including its creator. The normal duration is 12 hours. [Test configuration](prototype/round1/README.md#test-configuration-and-distribution)

An iOS app concept for noticing everyday discoveries through photo invitations, individual photo letters and a shared journal. Swift and SwiftUI are the intended implementation tools.

## Proposal

- [English — original concept proposal](docs/English/Match_Me_Concept_Proposal_EN.docx)
- [Chinese / 中文 — 原始概念提案](docs/Chinese/Match_Me_Concept_Proposal_ZH.docx)

The original documents retain the previous working name Match Me. The current name is **Curio**.

## Historical · Planned features

These are proposed features, not completed functionality. The first test focuses on one invitation → reply → journal exchange. Curio is the selected project. See the [Round One thread and journal rules](docs/design/Curio_Design_One_Pagers.md).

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

## Historical · Plan and feasibility test

[Curio's four-week plan](docs/plans/Four_Week_Plan.md) is written in English, with all checkpoints before Friday class.

Before **Friday, November 20, 2026**, build and test a small Curio feasibility prototype in parallel with a separate Exercising Companion prototype. On November 20, compare findings with classmates and the professor and choose one project. Full implementation continues only for the selected project; the other is paused. If Curio is selected, a usable MVP is due before November 27, followed by two weeks of testing and refinement, with completion around December 20.

## Historical · First prototype

[Four-view workflow, Firebase storage contract, SQL reference and acceptance tests](prototype/round1/README.md)

## Historical · Backend assignment

[Firebase backend feasibility brief and acceptance tests](docs/backend/Firebase_Backend_Test_Brief.md) — proposed data model, callable APIs, permissions and a real multi-user exchange test; temporary business rules are explicit, with frontend and final rule design deferred.

## AI dialogue

[Curio dialogue record](docs/ai-dialogue/Curio_AI_Dialogue.md) preserves original user wording and summarizes assistant responses, including naming and the visual prototype request.

## Historical Round One status

A runnable SwiftUI Round One simulator app now lives in `prototype/round1/cuiro round1`. The current local demo includes a two-column Discover feed, shared adaptive Polaroid collages, Inbox rows, Mine filters, a settings-based A–J scenario-account switcher, square photo crop/review, local thread chat and personalized saved journals. The SwiftUI target builds and the documented simulator checks cover Following, scenario fixtures, dark saved frames and retained pre-join conversation history.

The app still uses in-memory fixtures. Firebase packages resolve, and emulator configuration, rules and callable-function starters are present, but Auth/Firestore/Storage/Functions are not yet connected end to end from the iOS repository. Private access, real cross-device synchronization, transaction-safe ninth-slot acceptance and server-enforced expiry therefore remain incomplete. See the [current UI audit](prototype/round1/cuiro%20round1/docs/progress/Curio_UI_Flow_Audit_2026-11-19.md) and [progress dialogue](prototype/round1/cuiro%20round1/docs/ai-dialogue/Curio_Progress_Dialogue.md).

Current work is exclusively Curio. Earlier alternative-project comparison text is historical and does not define the next steps.


## Historical review and next decisions — December 2, 2026

Source baseline `6e4ca64`: [code/record checkpoint](docs/progress/Curio_Current_Checkpoint_2026-12-02.md). Current code uses in-memory fixtures, not an end-to-end Firebase service. The December 1 crop fix has historical simulator evidence; physical camera remains unverified.

- [AI / Simulator test list — no database stress](docs/testing/Curio_AI_NonDatabase_Test_List.md)
- [Owner physical iPhone and usability checks](docs/testing/Curio_User_iPhone_Test_List.md)
- [Style and Firebase decision questionnaire](docs/plans/Curio_Next_Decisions_Questionnaire.md)

These are test plans, not executed passes. The root dialogue contains the latest original instructions and the correction of the earlier wrong-project review.


[Reusable AI project workflow](docs/process/AI_Project_Workflow.md)
