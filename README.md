# NutriCore Platform

NutriCore is a cloud-native health platform for nutrition professionals.

The platform is designed around secure client communication, scheduling workflows, nutrition planning, file processing, document generation, and scalable service boundaries.

This repository acts as the central entry point for the NutriCore ecosystem. It contains platform-level documentation, architecture decisions, local development planning, service boundaries, and engineering workflow guidelines.

## Engineering Focus

NutriCore is built as a production-oriented backend platform with a focus on:

- Clean architecture
- Domain-driven service boundaries
- Security-first design
- API-first development
- Event-driven communication where it provides clear value
- Local development and infrastructure planning
- Pull-request based development workflow
- Documented architecture decisions

## Repository Role

The `nutricore-platform` repository is responsible for:

- Platform overview
- Architecture documentation
- Service map and domain boundaries
- Security model
- API guidelines
- Event-driven communication strategy
- Local development environment planning
- Roadmap and engineering workflow
- Cross-service decisions and documentation

Service implementation repositories can be added as service boundaries become stable.

## Documentation

| Document | Purpose |
|---|---|
| [Documentation Index](docs/index.md) | Central navigation page for NutriCore technical documentation |
| [Roadmap](docs/roadmap.md) | Product and engineering milestones |
| [Current Engineering Focus](docs/planning/current-engineering-focus.md) | Current completed, active, and next engineering work |
| [Architecture Overview](docs/architecture/overview.md) | High-level platform architecture |
| [Service Map](docs/architecture/service-map.md) | Planned services, responsibilities, data ownership, and communication patterns |
| [Diagram Alignment](docs/architecture/diagram-alignment.md) | How to read the planned architecture diagram against the service map |
| [Security Model](docs/security/security-model.md) | Authentication, authorization, roles, file security, chat security, and access control |
| [Security Bootstrap Limitations](docs/security/security-bootstrap-limitations.md) | Current temporary security limitations and replacement expectations |
| [API Guidelines](docs/architecture/api-guidelines.md) | REST API conventions, versioning, validation, error format, and review checklist |
| [Event-Driven Communication](docs/architecture/event-driven-communication.md) | RabbitMQ direction, event ownership, reliability, retry strategy, and async workflows |
| [Local Development](docs/development/local-development.md) | Docker-based local development environment |
| [Frontend Integration](frontend/README.md) | English and Ukrainian onboarding guides, current endpoints, and one-command local startup |
| [Nutritionist Dashboard Backend Contract](docs/contracts/nutritionist-dashboard-backend-contract.md) | Planned backend contract for the first dashboard integration |
| [ADR 0003: Defer Client Service Extraction](docs/adr/0003-defer-client-service-extraction.md) | Decision record for keeping the first client relationship read model in User Service |
| [Contributing](CONTRIBUTING.md) | Branch naming, commit style, pull requests, code review, and definition of done |

## Architecture Direction

NutriCore follows a modular-first architecture strategy.

The platform starts with clear domain boundaries and evolves toward independently deployable services when those boundaries become stable. Service extraction is driven by business responsibility, data ownership, security requirements, communication patterns, and operational need.

The goal is not to create microservices for the sake of technology. The goal is to design a system that can grow without becoming unclear, tightly coupled, or difficult to operate.

For the planned platform architecture view, see the [Architecture Overview](docs/architecture/overview.md).

The architecture diagram is a planning artifact. The [Diagram Alignment](docs/architecture/diagram-alignment.md) document explains how it should be read with the service map and MVP scope.

## Planned Platform Capabilities

- Identity and access management
- Nutrition professional and client profiles
- Nutrition plans and progress tracking
- Secure messaging
- Appointment scheduling
- Calendar integration direction
- File upload and metadata processing
- PDF document generation
- Notifications and background workflows
- Analytics and reporting direction

## Planned Technology Direction

- Java
- Spring Boot
- Spring Security
- PostgreSQL
- MongoDB
- RabbitMQ
- Redis
- MinIO / S3-compatible object storage
- Docker
- Kubernetes
- Helm
- GitHub Actions
- Prometheus
- Grafana

## Development Workflow

NutriCore follows an issue-based and pull-request based workflow:

1. Create or pick an issue
2. Move it to `In Progress`
3. Create a focused branch
4. Implement the change
5. Open a pull request
6. Review and merge
7. Move the issue to `Done`

For details, see [CONTRIBUTING.md](CONTRIBUTING.md).

## Local Development

NutriCore provides a Docker Compose setup for local infrastructure dependencies.

```sh
cp .env.example .env
../nutricore-api-gateway/mvnw -f ../nutricore-api-gateway/pom.xml package
../nutricore-auth-service/mvnw -f ../nutricore-auth-service/pom.xml package
../nutricore-user-service/mvnw -f ../nutricore-user-service/pom.xml package
docker compose up -d
docker compose ps
./scripts/smoke-local.sh
docker compose down
```

The default local setup assumes `nutricore-api-gateway`, `nutricore-auth-service`, and `nutricore-user-service` are checked out next to this repository.

For the full local setup guide, see [Local Development](docs/development/local-development.md).

## Current Status

NutriCore is in the platform foundation phase.

Current focus:

- Organization and repository setup
- Architecture documentation
- Service boundary design
- Security model definition
- API and event communication guidelines
- Local development planning
- CI and repository quality checks
- Service implementation planning
- Dashboard and Auth Service contract preparation

The current active backend planning focus is summarized in [Current Engineering Focus](docs/planning/current-engineering-focus.md).

## Project Philosophy

NutriCore is designed as a serious engineering initiative rather than a feature-only prototype.

The project prioritizes clear architecture, maintainable code, explicit decisions, secure workflows, and realistic backend engineering practices.
