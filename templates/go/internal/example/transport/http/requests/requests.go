package requests

import "example.com/example-app/internal/example/models"

type ListItemsQuery struct {
	Search string `form:"search"`
	Page   int    `form:"page,default=1" binding:"min=1"`
	Limit  int    `form:"limit,default=10" binding:"min=0"`
}

func (q ListItemsQuery) Filter() models.ItemFilter {
	return models.ItemFilter{Search: q.Search, Page: q.Page, Limit: q.Limit}
}
