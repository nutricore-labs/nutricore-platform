# User Service Implementation Plan

This document defines the initial implementation direction for the future NutriCore User Service.

The User Service owns platform profile data and the relationship between nutrition professionals and clients.

## Current Status

The User Service is planned. It is not implemented yet.

This plan should guide backend implementation after the Auth Service direction is clear.

## Responsibilities

The User Service owns:

- Nutrition professional profiles
- Client profiles
- Account settings direction
- Professional-client relationships
- Profile lifecycle state
- Relationship-based access validation

The User Service does not own:

- Credentials
- Access tokens
- Refresh tokens
- Nutrition plans
- Chat messages
- Appointment records
- Uploaded files
- Generated documents

## Professional Profile Direction

Professional profiles should support the MVP dashboard and client management workflow.

Initial professional profile fields may include:

- User id from Auth Service
- Display name
- Professional title
- Contact email direction
- Time zone
- Profile status
- Created-at and updated-at timestamps

Additional professional details should be added only when needed by real onboarding or dashboard flows.

## Client Profile Direction

Client profiles should support nutritionist-managed client workflows and the basic client dashboard.

Initial client profile fields may include:

- User id from Auth Service when the client has an account
- Display name
- Contact email direction
- Date of birth direction
- Time zone
- Profile status
- Created-at and updated-at timestamps

Sensitive health details should be owned by the domain that uses them, not placed into the generic profile model by default.

## Professional-Client Relationship Ownership

The professional-client relationship is a core security boundary.

The User Service should own relationship records that define:

- Professional id
- Client id
- Relationship status
- Assigned-at timestamp
- Ended-at timestamp direction
- Created-by direction

Other services should validate access through the User Service or a documented authorization model. They must not duplicate relationship ownership independently.

## Planned API Endpoints

Initial endpoint direction:

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/api/v1/users/me` | Return the current user's profile summary |
| `GET` | `/api/v1/professionals/{professionalId}` | Fetch professional profile |
| `PATCH` | `/api/v1/professionals/{professionalId}` | Update professional profile |
| `GET` | `/api/v1/clients` | List clients visible to the current professional |
| `POST` | `/api/v1/clients` | Create or invite a client profile direction |
| `GET` | `/api/v1/clients/{clientId}` | Fetch client profile if visible |
| `PATCH` | `/api/v1/clients/{clientId}` | Update client profile if allowed |
| `GET` | `/api/v1/relationships/professional-client` | Validate professional-client relationship direction |

Endpoint shape should be refined during implementation and documented with OpenAPI.

## Data Ownership

Primary storage direction: PostgreSQL.

Owned tables should cover:

- User profile summaries
- Professional profiles
- Client profiles
- Professional-client relationships
- Profile status history direction

The service should avoid storing credentials or token data.

## Access Validation Direction

User Service authorization must combine:

- Authenticated user identity
- Role
- Resource ownership
- Professional-client relationship status

Examples:

- A professional can list only assigned clients.
- A client can access only their own profile.
- Other services can validate relationship access before showing plans, appointments, files, documents, or conversations.

## Published Events

Potential User Service events:

- `ProfileCreated`
- `ProfileUpdated`
- `ProfessionalProfileCreated`
- `ClientProfileCreated`
- `ClientAssignedToProfessional`
- `ClientRemovedFromProfessional`

Events should include identifiers and minimal metadata, not unnecessary personal data.

## Testing Expectations

Initial tests should cover:

- Profile creation validation
- Professional profile updates
- Client profile updates
- Professional-client assignment
- Relationship access validation
- Denied access for unrelated professionals and clients
- Event publishing direction where implemented

Integration tests should cover PostgreSQL persistence once the service implementation exists.

## Open Questions

- Whether clients can self-register in the first MVP or must be invited by a nutrition professional
- Exact client onboarding fields
- Relationship lifecycle states
- Whether profile search is needed in MVP
- How User Service should expose relationship validation to other services
