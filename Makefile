# Service ciblé, modifiable à l'appel : make <cible> SERVICE=ledger
SERVICE ?= wallet
DB_URL  ?= postgres://payments:payments@localhost:5432/$(SERVICE)?sslmode=disable
MIGRATE := migrate -path db/$(SERVICE)/migrations -database "$(DB_URL)"

.PHONY: migrate-up migrate-down migrate-version migrate-new

# Applique toutes les migrations en attente
migrate-up:
	@$(MIGRATE) up

# Annule la dernière migration
migrate-down:
	@$(MIGRATE) down 1

# Affiche la version actuelle du schéma
migrate-version:
	@$(MIGRATE) version

# Crée une migration : make migrate-new name=add_something
migrate-new:
	@test -n "$(name)" || (echo "usage: make migrate-new name=add_something" && exit 1)
	migrate create -ext sql -dir db/$(SERVICE)/migrations -seq $(name)
