# Architecture Diagram Alignment

This document explains how the planned architecture diagram should be read alongside the service map.

## Current Status

The architecture diagram is a planning artifact.

It shows a possible long-term platform shape. It does not mean every service, queue, provider, database, observability tool, or integration is implemented.

## Source Of Truth

Use the documents in this order:

1. [Service Map](service-map.md) for service ownership and boundaries
2. [Security Model](../security/security-model.md) for access control direction
3. [Event-Driven Communication](event-driven-communication.md) for asynchronous communication direction
4. [Architecture Diagram](../assets/architecture-diagram.png) for a visual planning view

If the diagram and service map disagree, update the service map first, then adjust the diagram.

## Diagram Scope

The current diagram includes:

- API Gateway direction
- Auth, User, Client, Nutrition, Scheduling, File, Chat, Document, and Notification services
- Per-service data ownership direction
- RabbitMQ event and queue direction
- Object storage direction
- Redis and PostgreSQL platform dependencies
- Observability and Kubernetes direction
- Optional integrations such as Telegram and external notification providers

## Important Interpretation Notes

The diagram is intentionally broader than the first MVP.

MVP priority remains:

- Nutritionist onboarding
- Nutritionist dashboard
- Client list
- Client profile
- Basic nutrition plan
- Client progress tracking
- Notes or simple communication
- Appointments and calendar
- Basic client dashboard

Post-MVP capabilities such as secure real-time chat, video consultations, advanced file workflows, generated documents, and AI-assisted analysis should not be treated as implemented.

## Service Naming Alignment

The service map currently uses these logical service names:

| Service map name | Diagram name | Notes |
|---|---|---|
| API Gateway | API Gateway | Same boundary |
| Auth Service | `auth-service` | Same boundary |
| User Service | `user-service` | Same boundary |
| Nutrition Service | `nutrition-service` | Same boundary |
| Scheduling Service | `scheduling-service` | Same boundary |
| Chat Service | `chat-service` | Planned beyond the earliest MVP |
| File Service | `file-service` | File ownership boundary |
| Document Service | `document-service` | Generated document boundary |
| Notification Service | `notification-service` and workers | Diagram expands this into orchestration and delivery workers |
| Analytics Service | Not shown as a dedicated service | Analytics remains a later direction |

The diagram also shows `client-service`. The current service map places client profiles and professional-client relationships under User Service. If client management becomes large enough to justify its own service later, that split should be documented in the service map and an ADR before implementation.

## Update Rules

Update the diagram when:

- A service boundary changes
- A database ownership decision changes
- A new external provider becomes part of the plan
- A queue or event flow becomes part of the planned architecture
- Observability or deployment direction changes

Do not update the diagram only to make the architecture look larger.

## Review Checklist

Before merging diagram changes, check:

- [ ] The diagram does not claim planned services are implemented
- [ ] Service names match the service map or differences are explained
- [ ] Data ownership is not misleading
- [ ] MVP and post-MVP scope remain separate
- [ ] Optional integrations are marked or described as optional
- [ ] Related docs are linked from the documentation index
