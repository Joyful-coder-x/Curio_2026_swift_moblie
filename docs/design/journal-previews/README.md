# CURIO journal appearance studies

Compare the same prompt and contributions across three journal interiors. The host photograph stays in the first slot. Look at the margins beside later photos to see how each style treats handwriting, paper and decoration.

![Three theme interiors, from left to right: Everyday Notebook, Botanical Scrapbook and Playful Doodle](three-theme-comparison.png)

| Theme | Page at full size | Complete illustration sheet |
|---|---|---|
| Everyday Notebook | [Ruled notebook page](daily-notebook.png) | [38 line drawings](daily-notebook-assets.png) |
| Botanical Scrapbook | [Botanical journal page](botanical-scrapbook.png) | [12 plates with paper backgrounds](botanical-scrapbook-assets.png) |
| Playful Doodle | [Illustrated journal page](playful-doodle.png) | [31 character illustrations](playful-doodle-assets.png) |

[Compare all five photo layouts](five-layouts.png). Each example uses five contributions. The two-column layout fills rows from left to right. The organic layout demonstrates one fixed sequence of positions.

## Try the settings

Open `index.html` in a browser from a **local checkout of the repository**. Its relative URLs load the bundled font, texture tiles, photos and illustrations. Select a theme, override a pattern, its color or the paper color, then switch themes to check that your choices carry over. Reload the page to restore defaults. The preview uses sample contributors and static status text.

## Reproduce the checks and images

From the repository root, use Python 3 with Pillow and Playwright. Install the Playwright Chromium browser once, then run the script.

```sh
python -m pip install Pillow playwright
python -m playwright install chromium
python scripts/journal-themes/render_and_check.py
```

For an existing Chromium executable, set `CHROMIUM_PATH` to its absolute path. The script checks image integrity and layout behavior, renders the local HTML and writes the PNGs and [validation results](validation-results.json). Font rendering and antialiasing may vary by platform. Native iOS testing remains a separate milestone.

[Implementation specification](../JOURNAL_THEME_IMPLEMENTATION.md) · [Photo credits](PREVIEW_PHOTO_SOURCES.md) · [Theme files](../../../resources/journal-themes/)

The botanical interior uses the v2 wheat-paper palette and transparent die-cut stickers. [See all twelve stickers over dark paper](botanical-sticker-review.png). The separate botanical asset sheet above identifies the historical source plates. The third example contribution remains an original plate photograph.
