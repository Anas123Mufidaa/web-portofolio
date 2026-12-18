# Static deployment

The portfolio workflow uses Ubuntu, Dart 3.13.0, Jaspr CLI 0.23.5 and Node 24. It creates the site before contacting Vercel. Vercel needs no Dart runtime. Keep automatic Vercel Git deployment disabled if publication must remain manual.

1. Configure the GitHub repository variable `SITE_URL` with the approved HTTPS origin, without a page path. It is read at build time. The local fallback generates a localhost sitemap and omits canonical links. Never publish that fallback.
2. Set the production environment secrets `VERCEL_TOKEN`, `VERCEL_ORG_ID` and `VERCEL_PROJECT_ID` in GitHub. Require environment approval to restrict who can publish.
3. Pull requests and pushes run verification only. Check the test report, confirm photos and contact data, review the pending integrations, and obtain publication approval.
4. After approval only, run the Portfolio workflow on the default branch with the publish checkbox selected. It downloads the verified artifact into `.vercel/output` and uses the Vercel CLI with prebuilt output. No production command has been executed during implementation.
5. Check the nine canonical paths and redirects, social cards, sitemap and asset loading. If needed, promote the previous verified deployment from the Vercel dashboard.

## Local verification

Run `SITE_URL=https://portfolio.example npm run build` for a reserved example-domain test. Use the actual approved origin for release. The Dart finalizer checks per-route HTML, local targets and metadata, removes package fixtures and internal build metadata, and writes the sitemap. The subsequent `dart run tool/prepare_vercel.dart` packages static files and explicit page routes in `build/vercel-output/`. The root vercel.json records the static directory and URL convention. CI uses the generated [Build Output API](https://vercel.com/docs/build-output-api/v3) configuration and [prebuilt deployment](https://vercel.com/docs/cli/deploy).

GitHub-hosted verification and Vercel routing remain untested externally. The workspace had no Git repository or configured production domain. No remote, commit, push or deployment was created.
