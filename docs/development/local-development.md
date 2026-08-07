# Local Development Environment

This document describes the local development environment direction for the NutriCore platform.

The goal is to provide a consistent developer experience for running platform dependencies locally and preparing the system for service-based development.

## Goals

The local environment should make it easy to:

- Run required platform dependencies locally
- Develop services independently
- Test service communication
- Validate database and messaging integrations
- Keep environment setup predictable for contributors
- Prepare the platform for Docker-based orchestration

## Local Dependencies

NutriCore uses Docker Compose for local infrastructure dependencies.

The initial local environment includes:

| Dependency | Purpose |
|---|---|
| API Gateway | Local entry point for frontend/backend HTTP requests |
| Auth Service | Authentication, token issuing, and local identity bootstrap |
| User Service | User profile and first nutritionist dashboard read APIs |
| PostgreSQL | Transactional data for core services |
| MongoDB | Flexible document/message-oriented storage where appropriate |
| RabbitMQ | Asynchronous communication and background workflows |
| MinIO | S3-compatible object storage for uploaded files and generated documents |
| Redis | Token/session/cache direction where needed |
| MailHog | Local email testing |
| Prometheus | Local metrics collection direction |
| Grafana | Local observability dashboard direction |

## PostgreSQL

PostgreSQL is the primary relational database for transactional business data.

Planned usage:

- Auth Service
- User Service
- Nutrition Service
- Scheduling Service
- File metadata
- Document metadata
- Notification delivery records

Each service should own its schema or database.

Direct cross-service database access is not allowed.

The local Compose setup uses one PostgreSQL container with separate service schemas, so services can run together without sharing Flyway history or tables.

## MongoDB

MongoDB may be used where flexible document-like data is a better fit.

Planned usage direction:

- Chat message history
- Flexible metadata
- Future document-oriented read models

MongoDB should not be used as a default choice for all services. Its usage should be justified by the data model.

## RabbitMQ

RabbitMQ is used for asynchronous workflows.

Planned use cases:

- Notification delivery
- Appointment reminders
- File metadata processing
- Document generation
- Analytics updates
- Background processing

Messaging should be used when asynchronous processing provides a clear benefit.

## MinIO

MinIO provides S3-compatible object storage for local development.

Planned usage:

- Uploaded client files
- Generated PDF documents
- Archived documents
- File processing workflows

Services should store metadata in their own database and object references in MinIO.

## Redis

Redis may be used for short-lived data and performance-oriented workflows.

Potential usage:

- Refresh token/session direction
- Rate limiting direction
- Temporary verification data
- Caching direction

Redis should not become the source of truth for business data.

## MailHog

MailHog is used for local email testing.

Planned usage:

- Registration emails
- Appointment reminders
- Notification testing
- Document generation notifications

## Observability Direction

The local environment should support observability from the beginning.

Planned local observability:

- Health checks
- Application metrics
- Prometheus scraping
- Grafana dashboards
- Structured logging direction

Observability should be introduced gradually as services are implemented.

## Docker Compose Direction

The platform provides a root-level `docker-compose.yml` for local services and dependencies.

Expected local development structure:

```text
nutricore-platform/
  docker-compose.yml
  .env.example
  scripts/
    start-local.sh
    stop-local.sh
    reset-local.sh
nutricore-api-gateway/
nutricore-auth-service/
nutricore-user-service/
```

The default Compose build contexts assume the service repositories are checked out next to `nutricore-platform`.
If your local folder layout is different, update `API_GATEWAY_CONTEXT`, `AUTH_SERVICE_CONTEXT`, and `USER_SERVICE_CONTEXT` in `.env`.

The local environment should support:

- Starting the first backend services and dependencies with one command
- Reusing consistent ports
- Providing default credentials only for local development
- Keeping secrets out of version control
- Resetting local state when needed

## Quick Start

Copy the local environment example:

```sh
cp .env.example .env
```

Start the local infrastructure:

```sh
../nutricore-api-gateway/mvnw -f ../nutricore-api-gateway/pom.xml package
../nutricore-auth-service/mvnw -f ../nutricore-auth-service/pom.xml package
../nutricore-user-service/mvnw -f ../nutricore-user-service/pom.xml package
docker compose up -d
```

On Windows PowerShell, use the service wrapper scripts directly:

```powershell
..\nutricore-api-gateway\mvnw.cmd -f ..\nutricore-api-gateway\pom.xml package
..\nutricore-auth-service\mvnw.cmd -f ..\nutricore-auth-service\pom.xml package
..\nutricore-user-service\mvnw.cmd -f ..\nutricore-user-service\pom.xml package
docker compose up -d
```

Check running containers:

```sh
docker compose ps
```

Run the local gateway/auth/dashboard smoke test:

```sh
./scripts/smoke-local.sh
```

On Windows, run this script from Git Bash or WSL.

Stop the local infrastructure:

```sh
docker compose down
```

Reset local state, including Docker volumes:

```sh
docker compose down --volumes --remove-orphans
```

## Helper Scripts

The repository provides simple helper scripts for common local infrastructure tasks.

Start the local environment:

```sh
./scripts/start-local.sh
```

Stop the local environment:

```sh
./scripts/stop-local.sh
```

Reset local state, including Docker volumes:

```sh
./scripts/reset-local.sh
```

The reset script removes local dependency data. Use it when you need a clean local environment.

## Local Service URLs

| Service | URL or Address |
|---|---|
| API Gateway | `http://localhost:8080` |
| Auth Service | `http://localhost:8081` |
| User Service | `http://localhost:8082` |
| PostgreSQL | `localhost:5432` |
| MongoDB | `localhost:27017` |
| RabbitMQ | `localhost:5672` |
| RabbitMQ Management UI | `http://localhost:15672` |
| MinIO API | `http://localhost:9000` |
| MinIO Console | `http://localhost:9001` |
| Redis | `localhost:6379` |
| MailHog SMTP | `localhost:1025` |
| MailHog UI | `http://localhost:8025` |
| Prometheus | `http://localhost:9090` |
| Grafana | `http://localhost:3000` |

## Environment Variables

The repository provides `.env.example` with safe local defaults.

Real secrets must not be committed.

Developers should copy `.env.example` to `.env` before starting the local environment:

```sh
cp .env.example .env
```

Expected examples:

```text
POSTGRES_USER=nutricore
POSTGRES_PASSWORD=nutricore
POSTGRES_DB=nutricore
MONGODB_USERNAME=nutricore
MONGODB_PASSWORD=nutricore
RABBITMQ_DEFAULT_USER=nutricore
RABBITMQ_DEFAULT_PASS=nutricore
MINIO_ROOT_USER=nutricore
MINIO_ROOT_PASSWORD=nutricore-local-password
PROMETHEUS_PORT=9090
GRAFANA_PORT=3000
GRAFANA_ADMIN_USER=nutricore
GRAFANA_ADMIN_PASSWORD=nutricore-local-password
```

## Port Direction

Suggested local ports:

| Service | Port |
|---|---:|
| API Gateway | 8080 |
| Auth Service | 8081 |
| User Service | 8082 |
| PostgreSQL | 5432 |
| MongoDB | 27017 |
| RabbitMQ | 5672 |
| RabbitMQ Management | 15672 |
| MinIO API | 9000 |
| MinIO Console | 9001 |
| Redis | 6379 |
| MailHog SMTP | 1025 |
| MailHog UI | 8025 |
| Prometheus | 9090 |
| Grafana | 3000 |

Ports may change if conflicts appear.

## Development Principles

- Local setup should be simple and repeatable
- Infrastructure dependencies should be containerized
- Secrets should not be committed
- Each service should own its data
- Local dependencies should match production direction where reasonable
- Documentation should explain how to start, stop, and reset the environment

## Future Local Infrastructure Work

Future infrastructure tasks should add service metrics endpoints, Grafana dashboard provisioning, and structured log aggregation as backend services are implemented.
