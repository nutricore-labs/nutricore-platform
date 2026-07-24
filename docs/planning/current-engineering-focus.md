# Current Engineering Focus

This document captures the current NutriCore engineering direction so the roadmap, pull requests, and service planning stay aligned.

## Current Status

The platform has completed the first local infrastructure foundation:

- Docker Compose for local platform dependencies
- Safe `.env.example` defaults
- Helper scripts for starting, stopping, and resetting local infrastructure
- Local development documentation
- Initial Prometheus and Grafana direction for local observability

The architecture diagram has been added as a system-design planning artifact. It is useful for understanding the long-term microservice direction, but it should not be read as implemented production architecture.

## Active Work

The active backend planning focus is:

- Nutritionist dashboard backend contract
- Current security bootstrap limitations
- Auth Service repository creation plan
- Auth Service OpenAPI contract
- Auth Service MVP implementation slices
- Architecture diagram alignment with the written service map

This matches the current product direction: the frontend can continue dashboard work with temporary hardcoded data while backend contracts become clearer.

## Security Bootstrap Note

Spring Security may be connected in early service experiments with default behavior during local setup.

That state is temporary. Default credentials must not be treated as NutriCore authentication.

Before authentication is considered implemented, Auth Service work must replace default security behavior with explicit credential handling, token issuing, refresh token rotation, and tests.

## Auth Service Direction

Auth Service should be started as a separate service repository when the first real implementation slice begins.

Planned repository:

```text
nutricore-auth-service
```

The platform repository should prepare:

- Service responsibility and boundaries
- Security expectations
- API contract
- Repository creation plan
- MVP implementation order

The service repository should contain:

- Spring Boot Auth Service code
- Service-specific tests
- Service-specific Dockerfile
- Service-specific CI
- Service-local OpenAPI copy or generated API documentation

Do not place the first Auth Service Java implementation inside `nutricore-platform` unless a new ADR changes the repository strategy.

## Dashboard Direction

The nutritionist dashboard is currently an active frontend workflow.

The backend should support that work by defining a practical read contract first:

- Summary counters
- Compact assigned client list
- Upcoming appointments
- Recent activity
- Access control expectations

The first dashboard contract should avoid overbuilding analytics, AI, or real-time updates.

## Roadmap Reading

Read the roadmap as follows:

- Completed: local infrastructure foundation and platform documentation baseline
- Active: dashboard contract, security bootstrap clarity, and Auth Service start planning
- Planned next: create and scaffold `nutricore-auth-service` as a separate repository

## Notes For Mykola

Write this down:

```text
Auth Service is started when the separate repository has its first useful implementation slice, not when the platform diagram contains an auth-service box.
```

Read once now. Repeat before creating every new service repository until the habit feels automatic.
