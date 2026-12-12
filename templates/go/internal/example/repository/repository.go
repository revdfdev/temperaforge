package repository

import (
	"context"
	"errors"

	"example.com/example-app/internal/example/models"
)

var ErrNotFound = errors.New("item not found")

// Repository owns database access for the module. Replace the bodies with real queries.
type Repository struct{}

func New() *Repository {
	return &Repository{}
}

func (r *Repository) Get(ctx context.Context, id string) (models.Item, error) {
	return models.Item{}, ErrNotFound
}

func (r *Repository) List(ctx context.Context, filter models.ItemFilter) ([]models.Item, int64, error) {
	return []models.Item{}, 0, nil
}
