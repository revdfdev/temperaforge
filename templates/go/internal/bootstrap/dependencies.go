package bootstrap

import "context"

// InitDependencies connects every client the service uses (database, cache, NATS, Kafka …),
// through the shared module when the project has one.
func InitDependencies(ctx context.Context) error {
	return nil
}

// CloseDependencies closes the clients opened by InitDependencies, in reverse order.
func CloseDependencies(ctx context.Context) error {
	return nil
}
