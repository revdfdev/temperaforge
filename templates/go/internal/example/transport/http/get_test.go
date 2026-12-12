package http_test

import (
	"net/http"
	"net/http/httptest"
	"testing"

	"example.com/example-app/internal/example/repository"
	"example.com/example-app/internal/example/service"
	examplehttp "example.com/example-app/internal/example/transport/http"

	"github.com/gin-gonic/gin"
)

func router() *gin.Engine {
	gin.SetMode(gin.TestMode)
	r := gin.New()
	examplehttp.RegisterExampleRoutes(r.Group("/api/v1"), examplehttp.NewHandler(service.New(repository.New())))
	return r
}

func TestGetItemNotFound(t *testing.T) {
	w := httptest.NewRecorder()
	router().ServeHTTP(w, httptest.NewRequest(http.MethodGet, "/api/v1/example/items/missing", nil))
	if w.Code != http.StatusNotFound {
		t.Fatalf("status = %d, want 404", w.Code)
	}
}

func TestListItemsRejectsNegativeLimit(t *testing.T) {
	w := httptest.NewRecorder()
	router().ServeHTTP(w, httptest.NewRequest(http.MethodGet, "/api/v1/example/items?limit=-1", nil))
	if w.Code != http.StatusBadRequest {
		t.Fatalf("status = %d, want 400", w.Code)
	}
}
