# Auth Service Repository Creation Plan

This document defines how the future `nutricore-auth-service` repository should be created.

The goal is to start the Auth Service with enough structure to build safely, without adding fake complexity or empty service repositories.

## Current Status

The Auth Service is planned. Its implementation repository is not created in this platform repository.

The platform repository remains the source of truth for cross-service architecture, security direction, local infrastructure, and service planning.

Auth Service is considered started at the platform level when the repository plan, MVP implementation slices, and OpenAPI contract are ready for the first service repository pull request. It is considered started at the implementation level only after the separate `nutricore-auth-service` repository is created and receives its first useful Spring Boot slice.

## Repository Name

Planned repository:

```text
nutricore-auth-service
```

## When To Create It

Create the repository when the first Auth Service implementation work starts.

Minimum readiness:

- Auth Service responsibility is documented in the service map
- Auth Service implementation plan exists
- Local infrastructure can run PostgreSQL and Redis direction
- Initial OpenAPI contract is drafted
- First implementation issue is ready

## Initial Repository Contents

Expected starting files:

```text
README.md
.gitignore
.env.example
Dockerfile
.github/workflows/ci.yml
openapi/auth-service.yaml
docs/security.md
docs/local-development.md
src/main/
src/test/
```

The repository should start small. Add configuration only when it supports the first useful implementation.

## Spring Boot Direction

Initial stack direction:

- Java
- Spring Boot
- Spring Web
- Spring Security
- Spring Validation
- Spring Data JPA
- PostgreSQL driver
- Flyway or Liquibase for migrations
- Testcontainers when persistence integration tests are introduced

Avoid adding OAuth providers, messaging, Redis, or advanced observability until they are needed by a concrete task.

## Package Direction

Expected package direction:

```text
com.nutricore.auth
  api
  application
  config
  domain
  infrastructure
```

Suggested ownership:

| Package | Purpose |
|---|---|
| `api` | Controllers, request DTOs, response DTOs, API error mapping |
| `application` | Use cases such as login, refresh, logout, registration |
| `domain` | Account, credential, token, role, and audit concepts |
| `infrastructure` | Persistence, token signing, password hashing adapters |
| `config` | Spring configuration and security wiring |

## First Implementation Slice

The first useful slice should prove:

- Service starts locally
- CI runs build and tests
- Health endpoint works
- Default Spring Security credentials are replaced
- Login flow has a clear failing test or minimal implementation path

Do not create endpoints that return placeholder success for real authentication workflows.

## CI Direction

Initial CI should run:

- Build
- Unit tests
- Formatting or static checks if configured
- Docker image build when the Dockerfile exists

Deployment should not be added until there is an actual deployment target.

## Configuration Direction

Use `.env.example` for safe local placeholders.

Expected variables:

```text
SPRING_PROFILES_ACTIVE
SERVER_PORT
DB_HOST
DB_PORT
DB_NAME
DB_USERNAME
DB_PASSWORD
JWT_ISSUER
JWT_ACCESS_TOKEN_TTL
JWT_REFRESH_TOKEN_TTL
```

Secret values must be provided through local `.env` or environment-specific secret management, not committed defaults.

## Links

- [Service Repository Template](../development/service-repository-template.md)
- [Auth Service Implementation Plan](auth-service-plan.md)
- [Auth Service MVP Implementation Plan](auth-service-mvp-plan.md)
- [Service Creation Order](../planning/service-creation-order.md)
- [Security Bootstrap Limitations](../security/security-bootstrap-limitations.md)
