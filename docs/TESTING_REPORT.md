# Verification · 18 December 2026

## Production build

Dart 3.13.0, Jaspr CLI 0.23.5, Node 24, Tailwind 4.3.5 and Playwright 1.66.1 with local Chrome. The main build and an isolated copy with locked dependencies both emitted nine HTML pages. A reserved test origin verified absolute metadata in the isolated copy. The main build uses the local sitemap fallback. Formatting, strict analysis and all three Dart tests passed.

All 13 browser tests passed in both runs. The suite checks network and browser errors, images, headings, overflow, history, menu keyboard controls, project filtering, gallery dismissal, form options, disabled submission and no-JavaScript navigation. The browser ran at widths 360, 375, 390, 768, 1024, 1280, 1440 and 1920 px. The static artifact contains nine pages and no internal package files. Production CSS is 30,991 bytes. Main JavaScript is 141,026 bytes and the deferred filter chunk is 4,474 bytes before HTTP compression.

## Visual comparisons

Direct PNG comparison uses the Figma MCP exports in `.dart_tool/figma/ref_<node-number>.png`. Screenshots and difference maps are in `test-results/`. For CI without local exports, Playwright compares the downsampled actual frames with quarter-scale references kept in `e2e/figma/`. Regenerate those with `node e2e/reference.mjs` after re-exporting the reference frames. Reference images are excluded from production.

All full-size heights and widths matched. Pixelmatch uses threshold 0.12, ignores antialiasing by default and fails above 3% differing pixels. This is a regression tolerance. No exact pixel equality is claimed. Font rasterization, browser rounding, image compression and text wrapping can affect the differences. The Band reference has the desktop dropdown open.

| Frame | Reference px | Differing pixels |
|---|---|---|
| Home · 1:108 | 1440 × 6297 | 0.30% |
| Home · 1:1400 | 375 × 5184 | 0.68% |
| Film & Video · 1:258 | 1440 × 5986 | 0.29% |
| Film & Video · 1:1493 | 375 × 4252 | 0.78% |
| Film detail · 1:418 | 1440 × 4287 | 0.43% |
| Film detail · 1:1670 | 375 × 2993 | 0.97% |
| Bands · 1:546 | 1440 × 5280 | 0.41% |
| Bands · 1:1801 | 375 × 3305 | 1.18% |
| Band detail · 1:746 | 1440 × 4545 | 0.28% |
| Band detail · 1:1965 | 375 × 3044 | 0.97% |
| Events · 1:645 | 1440 × 5280 | 0.45% |
| Events · 1:1883 | 375 × 3329 | 1.30% |
| Event detail · 1:810 | 1440 × 4342 | 0.44% |
| Event detail · 1:2017 | 375 × 2999 | 1.39% |
| About · 1:1112 | 1440 × 3098 | 0.35% |
| About · 1:1732 | 375 × 3198 | 1.22% |
| Contact · 1:1192 | 1440 × 1309 | 0.62% |
| Contact · 1:2080 | 375 × 1810 | 0.80% |
| Menu · 1:2136 | 375 × 812 | 0.73% |

## Performance and accessibility

Lighthouse 13.9.0 mobile, Home over loopback with simulated throttling, one final audit. Performance 100, accessibility 95, best practices 100, SEO 100. First contentful paint 1.1 s, largest contentful paint 1.7 s, cumulative layout shift 0 and total blocking time 0 ms. An initial local connection reset disappeared after increasing the test server backlog. These values describe a lab run and do not establish field performance.

A Chrome Event Timing observer measured a maximum of 48 ms in a short local sequence of filter clicks and mobile menu controls on Film at 375 px. This is a diagnostic sample. Reliable field INP and production network metrics require real traffic.

The owner explicitly retained the Figma gray labels and client wordmarks despite insufficient contrast against light backgrounds. WCAG AA conformance is unresolved. Only Home was audited with Lighthouse. Cross-browser, physical devices, GitHub-hosted execution and a live Vercel domain remain unverified.
