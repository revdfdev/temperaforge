package http

import (
	"errors"
	"net/http"

	"example.com/example-app/internal/example/service"
	"example.com/example-app/internal/example/transport/http/requests"

	"github.com/gin-gonic/gin"
)

func (h *Handler) GetItem(c *gin.Context) {
	item, err := h.service.Get(c.Request.Context(), c.Param("id"))
	if errors.Is(err, service.ErrNotFound) {
		c.JSON(http.StatusNotFound, gin.H{"error": "Item not found."})
		return
	}
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Could not load the item."})
		return
	}
	c.JSON(http.StatusOK, item)
}

func (h *Handler) ListItems(c *gin.Context) {
	var q requests.ListItemsQuery
	if err := c.ShouldBindQuery(&q); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Check the search, page and limit values."})
		return
	}
	items, total, err := h.service.List(c.Request.Context(), q.Filter())
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Could not load items."})
		return
	}
	c.JSON(http.StatusOK, gin.H{"data": items, "total": total})
}
