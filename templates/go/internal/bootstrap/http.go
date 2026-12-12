package bootstrap

import (
	"net/http"

	examplehttp "example.com/example-app/internal/example/transport/http"

	"github.com/gin-gonic/gin"
)

// BuildRouter exposes every module over HTTP. Shared middleware and auth come from the
// shared module when the project has one.
func BuildRouter(m *Modules) *gin.Engine {
	app := gin.New()
	app.Use(gin.Recovery())
	app.GET("/health", func(c *gin.Context) { c.Status(http.StatusOK) })

	api := app.Group("/api/v1")
	examplehttp.RegisterExampleRoutes(api, examplehttp.NewHandler(m.Example))

	return app
}
