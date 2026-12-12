package service

import (
	"context"
	"errors"

	"example.com/example-app/internal/example/models"
	"example.com/example-app/internal/example/repository"
)

var ErrNotFound = errors.New("item not found")

type Service struct {
	repo *repository.Repository
}

func New(repo *repository.Repository) *Service {
	return &Service{repo: repo}
}

func (s *Service) Get(ctx context.Context, id string) (ItemDTO, error) {
	item, err := s.repo.Get(ctx, id)
	if errors.Is(err, repository.ErrNotFound) {
		return ItemDTO{}, ErrNotFound
	}
	if err != nil {
		return ItemDTO{}, err
	}
	return toDTO(item), nil
}

func (s *Service) List(ctx context.Context, filter models.ItemFilter) ([]ItemDTO, int64, error) {
	items, total, err := s.repo.List(ctx, filter)
	if err != nil {
		return nil, 0, err
	}
	out := make([]ItemDTO, 0, len(items))
	for _, it := range items {
		out = append(out, toDTO(it))
	}
	return out, total, nil
}
