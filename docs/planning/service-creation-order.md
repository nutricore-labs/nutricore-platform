# Initial Service Creation Order

This document defines the planned order for creating NutriCore service repositories.

The goal is to keep the GitHub organization clean and avoid creating empty repositories before a service has a real implementation path.

## Why Not Create Everything At Once

NutriCore should not create all planned service repositories immediately.

Creating many empty repositories too early can:

- Make the organization harder to navigate
- Create maintenance overhead before implementation starts
- Encourage premature microservice decisions
- Hide which services are actually active
- Make architecture look more mature than the implementation really is

Service repositories should appear when there is a focused implementation issue and a clear reason to start code.

## Platform Repository Role

The `nutricore-platform` repository remains the source of truth for:

- Architecture direction
- Service boundaries
- ADRs
- Local infrastructure
- Cross-service planning
- Shared development conventions

Service repositories should contain implementation-specific code and documentation for one service.

## Suggested Creation Order

| Order | Repository | Reason |
|---:|---|---|
| 1 | `nutricore-infra` | Centralizes deployment and operational configuration when local Compose grows beyond the platform repository |
| 2 | `nutricore-auth-service` | Authentication and token lifecycle are foundational for protected backend APIs |
| 3 | `nutricore-user-service` | Owns profiles and professional-client relationships used by MVP workflows |
| 4 | `nutricore-nutrition-service` | Supports the primary MVP nutritionist workflow: plans, progress, and notes |
| 5 | `nutricore-scheduling-service` | Adds appointments and availability once identity and users exist |
| 6 | `nutricore-chat-service` | Secure communication should follow relationship and auth boundaries |
| 7 | `nutricore-file-service` | File handling should start when upload/document workflows become concrete |
| 8 | `nutricore-document-service` | PDF and generated document workflows depend on source data and file storage |
| 9 | `nutricore-notification-service` | Notification orchestration depends on events from other services |

This order is a planning direction, not a requirement to extract every service immediately.

## Dependency Direction

Initial dependency direction:

- Auth Service enables protected APIs.
- User Service provides profile and relationship context.
- Nutrition Service depends on user identity and relationship validation.
- Scheduling, chat, files, and documents depend on identity and user relationships.
- Notification Service depends on events produced by other services.

Direct cross-service database access is not allowed.

## First Repository To Create

The first service repository should be `nutricore-auth-service` unless infrastructure configuration becomes large enough to justify a separate `nutricore-infra` repository first.

For near-term backend implementation, Auth Service should come before User Service because other services need a clear authentication and authorization foundation.

## Links

- [Roadmap](../roadmap.md)
- [Service Map](../architecture/service-map.md)
- [Service Repository Template](../development/service-repository-template.md)
- [ADR 0002: Start with Modular Boundaries Before Service Extraction](../adr/0002-start-with-modular-boundaries.md)
