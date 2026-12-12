package bootstrap

import (
	"context"
	"net/http"
	"os"
)

type App struct {
	HttpServer *http.Server
}

// NewApp initialises dependencies, runs seeds, builds modules once and exposes them on every transport.
func NewApp(ctx context.Context) (*App, error) {
	if err := InitDependencies(ctx); err != nil {
		return nil, err
	}
	if err := EnsureSeeds(ctx); err != nil {
		return nil, err
	}

	modules := NewModules()
	// Extra transports go here, one bootstrap file each, e.g. RegisterNats(modules).

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}
	return &App{
		HttpServer: &http.Server{Addr: ":" + port, Handler: BuildRouter(modules)},
	}, nil
}

func (a *App) StartApp() error {
	return a.HttpServer.ListenAndServe()
}

func (a *App) Close(ctx context.Context) error {
	if err := a.HttpServer.Shutdown(ctx); err != nil {
		return err
	}
	return CloseDependencies(ctx)
}
