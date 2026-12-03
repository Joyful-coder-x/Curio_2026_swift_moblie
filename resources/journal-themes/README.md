# CURIO journal themes
Exactly three theme folders: [daily-notebook](daily-notebook/), [botanical-scrapbook](botanical-scrapbook/), [playful-doodle](playful-doodle/).

Start with [JOURNAL_THEME_IMPLEMENTATION.md](../../docs/design/JOURNAL_THEME_IMPLEMENTATION.md). Each theme contains README.md (art direction/rights), theme.json (draft defaults), palette.json, asset-manifest.json, real third-party illustrations, a source photo-frame and note shape, and a tileable procedural texture. Shared fonts and third-party notices live outside these folders at ../journal-shared/ so there is one font copy.

These are resource packages and a proposed implementation contract; the existing Xcode target has not been modified. Historical design research remains reference material; this implementation document records the latest appearance model. No backend-provider change is implied.
