# Week 12 Progress — CURIO

I track my final project in the [CURIO repository](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie). This update covers the [app at 98e0648](https://github.com/Joyful-coder-x/Curio_2026_swift_moblie/tree/98e0648).

**Progress.** This week I worked with Codex on CURIO, a shared photo journal for iPhone. I chose handwritten titles for Home, Discover, Inbox and Mine, with Patrick Hand for the rest of the interface. The journal editor now offers 81 sticker assets across three themes and seven shapes. The project’s simulator checks covered the four headings, large text, and mixed English and Chinese text. The first Supabase migration was also deployed to a hosted test project.

**Problems.** The iOS prototype still saves journals and drawings to local JSON files, so two phones cannot yet edit the same journal. The demo closes a new journal after ten minutes, while the database uses one hour. The root README still mentions Firebase. If a local save cannot be decoded, the app quietly shows demo journals or an empty drawing layer.

**Plans.** I’ll first connect one complete flow to Supabase: create a journal on one phone, join with a photo on a second, and reopen the journal on both. I’ll use the deadline returned by the server. For the editor, I’ll place, resize and rotate a sticker, add a shape, then relaunch to check that everything stays in place. I’ll also check the camera and spoken VoiceOver labels on my iPhone.

**Questions.** After everyone has added a photo, would a separate window for notes and stickers make the journal more fun? I’d like classmates to try the current flow before I settle on the timing.


### 2026-12-04 — Round 2 interaction-test baseline

For the next interaction test I chose a single one-hour session, long enough for people to respond to one another. I chose Supabase as the project backend. The earlier questions above document what I was considering when I wrote the report. The local demo still needs to use the server deadline.
