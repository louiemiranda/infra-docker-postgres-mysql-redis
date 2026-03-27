.PHONY: up down logs restart ps clean help postgres mysql redis psql mysql-cli redis-cli

help:
	@echo "Available commands:"
	@echo "  make up              - Start all services"
	@echo "  make down            - Stop all services"
	@echo "  make down-v          - Stop all services and remove volumes"
	@echo "  make restart         - Restart all services"
	@echo "  make ps              - Show service status"
	@echo "  make logs            - View service logs (follow mode)"
	@echo "  make logs-postgres   - View PostgreSQL logs"
	@echo "  make logs-mysql      - View MySQL logs"
	@echo "  make logs-redis      - View Redis logs"
	@echo "  make psql            - Connect to PostgreSQL"
	@echo "  make mysql-cli       - Connect to MySQL"
	@echo "  make redis-cli       - Connect to Redis"
	@echo "  make clean           - Stop services and remove volumes"

up:
	docker-compose up -d
	@echo "✓ Services started"

down:
	docker-compose down
	@echo "✓ Services stopped"

down-v:
	docker-compose down -v
	@echo "✓ Services stopped and volumes removed"

restart:
	docker-compose restart
	@echo "✓ Services restarted"

ps:
	docker-compose ps

logs:
	docker-compose logs -f

logs-postgres:
	docker-compose logs -f postgres

logs-mysql:
	docker-compose logs -f mysql

logs-redis:
	docker-compose logs -f redis

psql:
	docker-compose exec postgres psql -U postgres -d app_db

mysql-cli:
	docker-compose exec mysql mysql -u root -p

redis-cli:
	docker-compose exec redis redis-cli

clean: down-v
	@echo "✓ All services and volumes cleaned"
