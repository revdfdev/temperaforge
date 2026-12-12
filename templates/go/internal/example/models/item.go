package models

type Item struct {
	ID   string `json:"id" bson:"_id"`
	Name string `json:"name" bson:"name"`
}

// ItemFilter is shared by transport, service and repository, so it lives here.
type ItemFilter struct {
	Search string
	Page   int
	Limit  int // 0 means no cap; every other filter still applies
}
