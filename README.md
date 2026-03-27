# Infra Docker Postgres MySQL Redis

A generic infrastructure Docker setup for PostgreSQL, MySQL, and Redis with Docker Compose.

**Author:** [jlxm.xyz](https://jlxm.xyz)

## Overview

This project provides a complete, production-ready Docker Compose configuration for running PostgreSQL, MySQL, and Redis together in isolated containers with proper networking, volume persistence, and health checks.

## Services

- **PostgreSQL 15** - Advanced open-source relational database
- **MySQL 8.0** - Popular open-source relational database
- **Redis 7** - In-memory data structure store for caching and sessions

## Prerequisites

- Docker Engine 20.10+
- Docker Compose 2.0+
- macOS, Linux, or Windows (WSL2)

## Quick Start

### 1. Clone the Repository

```bash
git clone <repository-url>
cd infra-docker-postgres-mysql-redis
```

### 2. Configure Environment Variables

```bash
cp .env.example .env
```

Edit `.env` to customize your configuration (optional):

```env
# PostgreSQL
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
POSTGRES_DB=app_db
POSTGRES_PORT=5432

# MySQL
MYSQL_ROOT_PASSWORD=root
MYSQL_DATABASE=app_db
MYSQL_USER=app_user
MYSQL_PASSWORD=app_password
MYSQL_PORT=3306

# Redis
REDIS_PORT=6379
```

### 3. Start Services

```bash
docker-compose up -d
```

### 4. Verify Services

```bash
docker-compose ps
```

You should see all three services running.

## Usage Examples

### PostgreSQL

Connect to PostgreSQL:

```bash
docker-compose exec postgres psql -U postgres -d app_db
```

Connection string:
```
postgresql://postgres:postgres@localhost:5432/app_db
```

### MySQL

Connect to MySQL:

```bash
docker-compose exec mysql mysql -u root -p
# Enter password: root
```

Connection string:
```
mysql://app_user:app_password@localhost:3306/app_db
```

### Redis

Connect to Redis:

```bash
docker-compose exec redis redis-cli
```

Connection string:
```
redis://localhost:6379
```

## Volume Persistence

- **PostgreSQL**: Data stored in `postgres_data` volume
- **MySQL**: Data stored in `mysql_data` volume
- **Redis**: Data stored in `redis_data` volume

Volumes are automatically created and managed by Docker Compose.

## Health Checks

All services include health checks that verify:
- **PostgreSQL**: Database readiness
- **MySQL**: Server responsiveness
- **Redis**: PING response

Check health status:

```bash
docker-compose ps
```

## Networking

All services are connected through a custom bridge network `infra_network`, allowing them to communicate by service name.

### Service-to-Service Communication

- PostgreSQL hostname: `postgres`
- MySQL hostname: `mysql`
- Redis hostname: `redis`

Example from another container:
```bash
docker-compose exec postgres psql -h mysql ...
```

## Common Commands

### Start Services

```bash
docker-compose up -d
```

### Stop Services

```bash
docker-compose down
```

### Stop Services and Remove Volumes

```bash
docker-compose down -v
```

### View Logs

```bash
docker-compose logs -f
```

View specific service logs:
```bash
docker-compose logs -f postgres
docker-compose logs -f mysql
docker-compose logs -f redis
```

### Restart Services

```bash
docker-compose restart
```

### Access Service Shells

```bash
docker-compose exec postgres bash
docker-compose exec mysql bash
docker-compose exec redis sh
```

## Configuration Details

### PostgreSQL
- Image: `postgres:15-alpine`
- Alpine variant for smaller image size
- Automatic restart unless manually stopped
- Data persistence across container restarts

### MySQL
- Image: `mysql:8.0`
- Uses native password authentication
- Automatic restart unless manually stopped
- Supports custom user creation

### Redis
- Image: `redis:7-alpine`
- Append-only file (AOF) enabled for data persistence
- Alpine variant for smaller image size
- Default port: 6379

## Troubleshooting

### Services Won't Start

Check logs:
```bash
docker-compose logs
```

### Can't Connect to Services

Verify services are running:
```bash
docker-compose ps
```

Verify port mappings by checking your `.env` file.

### Volumes Not Persisting

Ensure volumes aren't deleted:
```bash
docker volume ls
```

Never use `docker-compose down -v` if you want to keep data.

### Permission Denied

May require `sudo` depending on your Docker installation:
```bash
sudo docker-compose up -d
```

## Security Recommendations

For production use:

1. **Change default passwords** in `.env`
2. **Use strong passwords** for all services
3. **Restrict network access** using firewall rules
4. **Enable authentication** on Redis:
   - Modify `docker-compose.yml` to add `requirepass`
5. **Use environment-specific configs** for different environments
6. **Keep Docker images updated** regularly
7. **Don't commit `.env`** to version control

## File Structure

```
infra-docker-postgres-mysql-redis/
├── docker-compose.yml    # Docker Compose configuration
├── .env.example          # Environment variables template
├── .env                  # Local environment variables (not versioned)
├── .gitignore            # Git ignore rules
└── README.md             # This file
```

## License

This project is authored by [jlxm.xyz](https://jlxm.xyz)

## Support

For issues or contributions, please check the repository or contact the author.
