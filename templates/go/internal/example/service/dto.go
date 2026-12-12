package service

import "example.com/example-app/internal/example/models"

type ItemDTO struct {
	ID   string `json:"id"`
	Name string `json:"name"`
}

func toDTO(it models.Item) ItemDTO {
	return ItemDTO{ID: it.ID, Name: it.Name}
}
