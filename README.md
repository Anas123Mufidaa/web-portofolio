# Faris Anugrah portfolio

Nine static Jaspr pages with Tailwind CSS 4 and selective Dart-to-JavaScript hydration. Use Dart 3.13.0, Node.js 24 and Python 3. The existing FVM pin can supply Dart locally.

```sh
dart pub get --enforce-lockfile
dart pub global activate jaspr_cli 0.23.5
npm ci
npm run dev
```

Open http://localhost:8080. For this checkout, prepend `export PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"` if the default Dart SDK is older.

```sh
npm run build
dart analyze --fatal-infos
dart test
npx playwright install chromium
npm test
```

The static output is in `build/jaspr/`. Use `PW_CHANNEL=chrome npm test` with installed Chrome. See [implementation status](docs/IMPLEMENTATION_PROGRESS.md), [testing](docs/TESTING_REPORT.md) and [deployment](docs/DEPLOYMENT.md) for release requirements.
