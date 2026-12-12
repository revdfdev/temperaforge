package http

import "github.com/gin-gonic/gin"

func RegisterExampleRoutes(r *gin.RouterGroup, handler *Handler) {
	items := r.Group("/example/items")
	items.GET("", handler.ListItems)
	items.GET("/:id", handler.GetItem)
}
