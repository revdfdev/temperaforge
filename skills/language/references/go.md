# Go service pattern

Applies to files matching ["**/*.go", "**/go.mod"].

Every Go service follows this layout. New projects start in it (`new-project go`); existing
repos converge on it: `scripts/check-layers.sh` fails only new violations, and its baseline only
shrinks. A repo's `AGENTS.md` holds that project's facts, never a different pattern.

## Layout
```
cmd/main.go                    starts the App; nothing else
cmd/<tool>/main.go             one-off tools: migrations, audits, permission syncs
internal/bootstrap/
  app.go                       lifecycle: NewApp (dependencies → seeds → transports), StartApp, Close
  dependencies.go              InitDependencies / CloseDependencies: every client (DB, cache, NATS …)
  modules.go                   NewModules: builds each module once (repository.New → service.New)
  http.go                      BuildRouter: gin, shared middleware, /api/v1 and /internal/v1, module routes
  nats.go kafka.go mqtt.go     one file per extra transport, only the ones the service uses
  <name>_scheduler.go          one file per background job (cron, outbox, accrual)
  <name>_consumer.go           one file per event consumer that belongs to no single module
  seed.go                      startup seeds
internal/<module>/
  models/                      one file per entity; also filter and query types shared by layers
  repository/                  database access; New()
  service/                     service.go (Service, New(repo)), dto.go, one file per capability
  provider/                    <service>_provider.go: calls to other services
  transport/http/
    handlers.go routes.go      Handler + NewHandler(svc); Register<Module>Routes(group, handler)
    get.go post.go put.go delete.go   handlers grouped by verb; a large capability (export, import)
                                      gets its own file beside them
    requests/                  request DTOs and binding
  transport/nats/
    handler.go                 RegisterHandlers(svc) error: subscribes everything for this module
    <subject>_events.go        one file per subject consumed
  <capability>/                module-only helpers as subpackages (engine/, password/, storage/)
internal/<capability>/         service-wide packages that belong to no module
```

## Transports
- Each transport has exactly one bootstrap file: `http.go`, `nats.go`, … It calls the matching
  `transport/<protocol>/` entry of every module. NATS is never wired in `modules.go`.
- `modules.go` builds services once; every transport, scheduler and consumer receives those instances.
- Handlers only translate: request or message → service call → response or ack. Business logic
  lives in `service/`, the same for every protocol.

## Dependencies
- `transport → service → repository → models`. A service calls other services only through `provider/`.
- Transport never imports `repository/`; types it needs live in `models/`.
- A module never imports another module's `repository/` or `transport/`; it uses that module's `service/`.
- `scripts/check-layers.sh` enforces this. A failure is a design problem, not a script problem.

## Shared code
- If the project has a shared module (the repo's `AGENTS.md` names it), use its packages first:
  database, messaging, responses, HTTP utils, middleware, validation, config, cache. Never copy one
  of its helpers into a service; a helper several services need goes into the shared module first.
- No shared module: service-wide shared code lives in `internal/shared/`.

## Review
- Resources: close response bodies and cursors, stop timers and tickers, call `cancel()`; `defer` cleanup, but not inside long-running loops.
- Goroutines: each has an owner and exits on `ctx.Done()`; a channel is closed by its owner; no goroutine per row.
- Shared state: mutexes correct, no slice retention, maps and caches bounded; `go test -race` when concurrency changed.
- Context passes through every call; errors are wrapped and returned, never dropped.
- Error & nil boundaries: check `sql.ErrNoRows`, `os.ErrNotExist`, `context.Canceled`/`DeadlineExceeded`, typed nil interfaces, and `rows.Err()` after cursor loops on the first pass; never ignore `Close()` errors on writes.
- Handlers stay thin, repository concerns stay in `repository/`, interfaces belong to their consumer, shared packages are not dumping grounds.
- Crypto: `crypto/rand` (never `math/rand`) for security values, `subtle.ConstantTimeCompare` for MACs and tokens, never `InsecureSkipVerify: true`.

## Delivery
- `Dockerfile` builds one static binary into a distroless non-root image, tagged with the commit SHA.
  Deployment is `k8s/` and ArgoCD; never `kubectl` by hand.

## Done
- `gofmt`, `go vet ./...`, `scripts/check-layers.sh` and `go test ./...` pass; focused tests for changed behaviour.
- Run `gofmt` on the files you changed only; `gofmt -w` on a package reformats files you did not touch.
