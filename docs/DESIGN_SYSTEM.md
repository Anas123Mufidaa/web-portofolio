# Figma design audit

Page 1 contains no named styles or variable collections. Values below come from layer properties. No animation durations, easing curves or tablet breakpoint were supplied.

- Outfit, weights 300 through 700 in steps of 100. Desktop navigation uses 12 px Medium and 2.4 px tracking.
- Main ink #0e0e0e, paper #ffffff, secondary labels #8a8a8a, rules #e5e5e5, form surface #f6f6f6. Check low-contrast labels against WCAG before release.
- Desktop frame 1440 px with 80 px side padding, 1280 px inner width and two 628 px photo cards separated by 24 px. Mobile frame 375 px with 20 px padding and 335 px stacked cards.
- Home hero uses a vertical black overlay with opacity 15%, 30%, 78% at 0%, 50%, 100%. Use the source photo as a cover image.
- Proposed intermediate behavior uses fluid gutters, stacked content and compact navigation until desktop controls fit. Preserve full-bleed imagery and constrain text width. Verify at 360, 375, 390, 768, 1024, 1280, 1440 and 1920 px. Only 375 and 1440 have direct references.

The wide layout switches at 64rem as an implementation threshold for the two navigation groups. This is inferred from available space. No motion is added. The dropdown uses the source shadow (0, 12, 32, 12% black), and pills use a 999 px radius.

The owner retained original contrast on light surfaces after the Lighthouse audit. See [testing limitations](TESTING_REPORT.md). The site uses CSS-first Tailwind with full static class strings in Dart. The stylesheet source is styles/tailwind.css. Never edit web/styles/app.css directly.
