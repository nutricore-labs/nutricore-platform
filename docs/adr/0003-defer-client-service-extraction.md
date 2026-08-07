# ADR 0003: Defer Client Service Extraction

## Status

Accepted

## Context

The platform architecture diagram shows `client-service` as a planned core domain service for client management.

The current MVP focus is the nutritionist workflow: onboarding, dashboard, client list, client profile, basic nutrition plans, progress tracking, notes, and appointments.

The first backend implementation already has:

- `nutricore-api-gateway`
- `nutricore-auth-service`
- `nutricore-user-service`

The first dashboard and client relationship read APIs are implemented in User Service because the current service map keeps professional profile and professional-client relationship ownership there until the boundary is proven.

Creating a separate `client-service` repository immediately would add another deployable service, CI workflow, local runtime dependency, authentication surface, and service-to-service contract before the MVP screens have validated the boundary.

## Decision

NutriCore will not create a separate `client-service` repository yet.

For the current MVP phase:

- User Service owns nutrition professional profile direction.
- User Service owns the first persisted professional-client relationship read model.
- User Service exposes the first client list and client relationship summary APIs.
- Nutrition, scheduling, file, and future notification services must not directly read User Service database tables.

`client-service` remains a planned extraction boundary, not an implemented service.

## Extraction Signals

Create `client-service` when several of these signals are true:

- Client lifecycle rules become larger than basic profile and relationship reads.
- Client invitation, onboarding, consent, or status transitions need their own workflow.
- Nutrition, scheduling, file, and notification services need a stable client ownership API.
- Client profile data starts changing independently from user account/profile data.
- User Service becomes a coordination point for too many client-specific responsibilities.
- The frontend needs client management flows that are not naturally part of the nutritionist dashboard read model.

## Planned Ownership After Extraction

If extracted, Client Service should own:

- Client profile summary
- Nutritionist-client relationship
- Client status
- Client goals and relationship metadata
- Client invitation and onboarding direction, if needed

Auth Service should continue to own credentials, roles, authentication sessions, and token issuing.

Nutrition Service should own nutrition plans, meals, notes, and progress records once that service is introduced.

Scheduling Service should own appointments, availability, and reminders once that service is introduced.

## Consequences

Positive:

- Keeps the current backend small enough for an early-stage team.
- Avoids creating empty or weakly justified service repositories.
- Lets the MVP screens validate the actual client management boundary.
- Keeps the architecture diagram useful as a direction without pretending everything is implemented.

Negative:

- User Service temporarily contains client relationship read concerns.
- A later extraction may require moving database tables and API ownership.
- Cross-service contracts for client ownership are deferred.

## Validation

This decision should be revisited after the MVP client list and client profile flows are implemented against real backend APIs.
