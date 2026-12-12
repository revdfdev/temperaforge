package bootstrap

import (
	"example.com/example-app/internal/example/repository"
	"example.com/example-app/internal/example/service"
)

// Modules holds each module's service, built once and shared by every transport.
type Modules struct {
	Example *service.Service
}

func NewModules() *Modules {
	return &Modules{
		Example: service.New(repository.New()),
	}
}
