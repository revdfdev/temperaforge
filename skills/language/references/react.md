# React app pattern (TypeScript, RTK Query)

Applies to files matching ["**/*.ts", "**/*.tsx"].

Every React project follows this pattern. New projects start in it (`new-project react`);
existing repos converge on it through the stack's check, whose baseline only shrinks.
A repo's `AGENTS.md` holds that project's facts, never a different pattern.

## Layout
- `src/main.tsx` starts the app; `src/App.tsx` holds providers and routes (react-router).
- `src/core/` the store, the base RTK Query `api`, auth, error helpers, app-wide config.
- `src/shared/` UI components, hooks and utils used by more than one feature.
- `src/features/<feature>/` one feature: `api/` (endpoints injected into the base api),
  `components/`, `pages/`, `hooks/`, `types.ts`, and `index.ts` as its only public entry.

## Patterns
- Feature-first. A feature imports another feature only through its `index.ts`
  (`@/features/orders`), never a deep path. Inside its own feature, a file uses relative
  imports. `core/` and `shared/` never import features. The app shell (`App.tsx`, `src/app/`,
  `src/routes/`) may import pages directly so each route can be lazy-loaded.
  `eslint.boundaries.js` enforces this; existing violations live in `eslint-suppressions.json`
  and that file only shrinks (`npx eslint . --prune-suppressions` after fixing some).
- Server state lives in RTK Query; no copies of it in local or Redux state.
- Mutations always call `.unwrap()`; errors go to the toast through the `core/` error helper.
- Lists use backend pagination, sorting and filtering; keep the page on refresh.
- Data grids and dashboard/report charts use `@revdfdev/paper-grid` (`PaperGrid`, `insights`, `Paper*Chart`, `PaperStatTile`), wrapped in the app's grid component where one exists.
- Reuse `shared/` components before writing new ones.
- Type-check with `npx tsc --noEmit -p tsconfig.app.json`; `-p .` checks nothing in a
  composite config.

## Review
- Effects clean up timers, listeners, subscriptions and `AbortController`s; no stale closures.
- Boundary & runtime edge cases: handle rejected promises, empty/non-JSON error bodies, `AbortError` on cancel/unmount, nullable API fields, and `JSON.parse`/`localStorage` failures at the boundary on the first pass.
- Concurrent requests cannot overwrite each other's results; client-side collections stay bounded.
- No duplicated state; clear component responsibilities; no deep prop drilling or needless global state; API calls live in the feature's `api/`, types are not duplicated.
- Memoize only for a measured reason; long lists use a suitable rendering strategy.

## Delivery
- `Dockerfile` builds static files and serves them from unprivileged nginx on 8080.
- Image tagged with the commit SHA; deployment through `k8s/` and ArgoCD.

## Done
- `npx tsc --noEmit -p tsconfig.app.json`, `npx eslint .` and the relevant tests pass.
