# Android app pattern (Kotlin)

Applies to Android modules: a `build.gradle.kts` applying `com.android.*`, `AndroidManifest.xml`, `res/**`.
Read `kotlin.md` too.

**The project's existing UI decides the pattern.** A Views + XML app stays Views + XML and keeps the
structure it already has; a Compose app follows the Compose pattern below. Never mix in the other UI
toolkit or restructure a working app to match a template. New projects start from
`new-project android <dir> --ui compose|views`. A repo's `AGENTS.md` holds that project's facts.

## Layout (new projects)
- One `app` module; package `com.<name>.app`.
- `ui/<screen>/` one screen: its Activity or composable, its ViewModel, its UI state.
- `data/` repositories and data sources (files, network, database, preferences). `domain/` only when logic is shared by several screens.
- Dependencies are passed through constructors; no DI framework unless the project already has one.

## Patterns
- **Views + XML:** existing apps keep their structure (Activities, Fragments, objects, adapters).
  New screens: Activity or Fragment + a `ViewModel` exposing `StateFlow`, XML layouts, `RecyclerView` with `ListAdapter`/`DiffUtil`.
  View binding, not `findViewById` chains, when the project uses it.
- **Compose:** a `ViewModel` owns one immutable UI state (`StateFlow`); composables are stateless, take state down
  and send events up; `collectAsStateWithLifecycle()`; side effects only in `LaunchedEffect`/`DisposableEffect`.
- Strings, dimensions and colours in `res/` or the theme; no hardcoded user-facing text. Light and dark both work.
- Every screen has loading, empty, error and retry states.
- Secrets: Android Keystore; nothing secret in `BuildConfig`, resources, logs or the APK.

## Review
- Coroutines are lifecycle-bound (`viewModelScope`, `lifecycleScope`, `repeatOnLifecycle`); nothing outlives its screen
  unless a Service or WorkManager owns it.
- No disk, network, database or shell work on the main thread.
- State survives rotation and process death (ViewModel, `SavedStateHandle`, saved instance state); no Activity or View
  referenced from a ViewModel or long-lived object (leaks).
- Runtime permissions requested at the point of use, with the denied path handled; scoped storage and SAF respected
  for the app's `minSdk`; exported components and intents reviewed.
- `ContentResolver`, SAF, Binder and `PackageManager` boundaries: handle revoked URI permissions (`SecurityException`), stale/missing documents (`FileNotFoundException` or empty `Cursor`), and unsupported provider operations (`UnsupportedOperationException`) on the first pass.
- R8/ProGuard: reflection and serialization have keep rules; the release build is tested, not only debug.
- Lint is not silenced to pass; a suppression names the reason.

## Done
- `./gradlew lint testDebugUnitTest assembleDebug` passes; for a release change also `assembleRelease`.
- UI changes checked on a device or emulator, or reported "not verified".
