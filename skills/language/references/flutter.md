# Flutter app pattern (GetX)

Applies to files matching ["**/*.dart", "**/pubspec.yaml"].

Every Flutter project follows this pattern. New projects start in it (`new-project flutter`);
existing repos converge on it through the stack's check, whose baseline only shrinks.
A repo's `AGENTS.md` holds that project's facts, never a different pattern.

## Layout
- `lib/main.dart` starts the app: theme, translations, initial route.
- `lib/app/core/` theme tokens, shared widgets, helpers, constants.
- `lib/app/data/` `models/`, `providers/` (Dio API clients), `repositories/`.
- `lib/app/modules/<feature>/` one feature: `bindings/`, `controllers/`, `views/`, and `models/`
  only for view models no other feature uses.
- `lib/app/routes/` route names and pages. `lib/app/services/` app-wide GetX services (session, storage).

## Patterns
- GetX is the only state management. Controllers hold state; views stay dumb.
- Views talk to controllers only; controllers reach data through `data/repositories` or `data/providers`.
- One Dio client with one interceptor handles auth headers, refresh and logout on 401.
- A feature never imports another feature's files. Share through `core/`, `data/` or `services/`,
  and navigate by route name.
- Business calculations and authoritative state stay in the backend.
- Theme tokens only: no hardcoded colors or device sizes. Light and dark both work.
- Every user-facing string goes through `.tr`.
- Every screen has loading, empty, error and retry states.
- `scripts/check-imports.sh` enforces the feature and view boundaries.

## Review
- Controllers, stream subscriptions and timers are disposed in `onClose`; no use of a disposed controller after an `await`.
- Async work stops when its screen leaves; isolates and background tasks have an owner.
- Platform & async boundaries: guard `mounted` / controller disposal after `await`, and handle `DioException` (timeouts, offline, 401) and `PlatformException` at the boundary on the first pass.
- Widgets stay dumb; the feature controller owns state; navigation goes by route name.

## Done
- `flutter analyze`, `scripts/check-imports.sh` and the relevant `flutter test` suites pass.
- Run `dart format` only on files already formatted at HEAD (check with `dart format --output=none --set-exit-if-changed`); on others it rewrites the whole file.
