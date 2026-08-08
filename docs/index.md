# NutriCore Documentation

This page is the central index for NutriCore platform documentation.

NutriCore documentation is organized around architecture, security, development workflow, local infrastructure, and product planning.

## Platform Overview

| Document | Description |
|---|---|
| [Roadmap](roadmap.md) | Product and engineering milestones for the platform |
| [Current Engineering Focus](planning/current-engineering-focus.md) | Current completed, active, and next engineering work |
| [Service Creation Order](planning/service-creation-order.md) | Planned order and reasoning for creating future service repositories |
| [Architecture Overview](architecture/overview.md) | High-level platform architecture, core domains, communication direction, and engineering principles |
| [Service Map](architecture/service-map.md) | Planned service boundaries, responsibilities, data ownership, and communication patterns |
| [Architecture Diagram](assets/architecture-diagram.png) | Planned platform architecture diagram |
| [Diagram Alignment](architecture/diagram-alignment.md) | How to reconcile the planned diagram with service ownership docs |

## Architecture

| Document | Description |
|---|---|
| [API Guidelines](architecture/api-guidelines.md) | REST API design principles, versioning, validation, error format, and review checklist |
| [Event-Driven Communication](architecture/event-driven-communication.md) | RabbitMQ direction, event naming, event ownership, reliability, retry strategy, and async workflows |

## Security

| Document | Description |
|---|---|
| [Security Model](security/security-model.md) | Authentication, authorization, roles, access control, file security, chat security, and audit direction |
| [Security Bootstrap Limitations](security/security-bootstrap-limitations.md) | Temporary security bootstrap limits and required replacement work |

## Services

| Document | Description |
|---|---|
| [Auth Service Plan](services/auth-service-plan.md) | Initial implementation direction for authentication, tokens, roles, permissions, and security workflows |
| [Auth Service Repository Plan](services/auth-service-repository-plan.md) | Plan for creating the future `nutricore-auth-service` repository |
| [Auth Service MVP Implementation Plan](services/auth-service-mvp-plan.md) | Implementation slices for the first Auth Service work |
| [User Service Plan](services/user-service-plan.md) | Initial implementation direction for profiles, professional-client relationships, and access validation |

## Contracts

| Document | Description |
|---|---|
| [Nutritionist Dashboard Backend Contract](contracts/nutritionist-dashboard-backend-contract.md) | Planned backend contract for the nutritionist dashboard |
| [Auth Service OpenAPI](../openapi/auth-service.yaml) | Planned OpenAPI contract for the future Auth Service |

## Development

| Document | Description |
|---|---|
| [Local Development](development/local-development.md) | Docker-based local development environment and infrastructure dependencies |
| [Frontend Integration](../frontend/README.md) | English and Ukrainian frontend onboarding, endpoint status, and local full-stack startup |
| [Service Repository Template](development/service-repository-template.md) | Expected structure and conventions for future service repositories |
| [Contributing](../CONTRIBUTING.md) | Branch naming, commit style, pull request expectations, code review guidelines, and definition of done |

## Architecture Decision Records

| ADR | Status | Description |
|---|---|---|
| [ADR 0001](adr/0001-use-platform-oriented-repository-structure.md) | Accepted | Use a platform-oriented repository structure |
| [ADR 0002](adr/0002-start-with-modular-boundaries.md) | Accepted | Start with modular boundaries before service extraction |
| [ADR 0003](adr/0003-defer-client-service-extraction.md) | Accepted | Defer Client Service extraction until the boundary is proven |

## Documentation Principles

NutriCore documentation should be:

- Easy to navigate
- Close to the repository
- Updated together with architecture changes
- Written for contributors, reviewers, and future maintainers
- Clear enough to understand without private context

## Current Focus

The current documentation focus is platform foundation:

- Architecture direction
- Service boundaries
- Security model
- API and event communication standards
- Local development planning
- Contribution workflow
- Dashboard and Auth Service contract preparation
