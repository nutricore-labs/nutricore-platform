# Auth Service Implementation Plan

This document defines the initial implementation direction for the future NutriCore Auth Service.

The Auth Service is responsible for identity, authentication, authorization primitives, token lifecycle, and security-sensitive account workflows.

## Current Status

The Auth Service is planned. It is not implemented yet.

This plan should guide the first backend implementation work without implying that authentication already exists.

The future service repository creation plan is documented in [Auth Service Repository Creation Plan](auth-service-repository-plan.md). The first implementation slices are documented in [Auth Service MVP Implementation Plan](auth-service-mvp-plan.md).

## Responsibilities

The Auth Service owns:

- User registration credentials
- Login and logout
- Password hashing and credential validation
- Access token issuing
- Refresh token rotation
- Refresh token revocation
- Roles and permissions
- Authentication audit records
- Security-sensitive account state

The Auth Service does not own:

- Nutrition professional profile details
- Client profile details
- Professional-client relationships
- Nutrition plans
- Chat messages
- Appointment records
- Uploaded files or generated documents

## Initial Authentication Flow

Planned initial flow:

1. User registers with safe credential input.
2. Auth Service stores credential records in PostgreSQL.
3. User logs in with email and password.
4. Auth Service validates credentials.
5. Auth Service issues a short-lived access token and a refresh token.
6. Refresh tokens are stored server-side and rotated on refresh.
7. Logout revokes the active refresh token.

Access tokens should contain only the claims needed for authorization decisions.

## Token Direction

Access token claims should include:

- Subject user id
- Role
- Token type
- Issued-at time
- Expiration time

Refresh token records should include:

- Token id
- User id
- Token hash
- Issued-at time
- Expiration time
- Revoked-at time
- Replaced-by token id direction
- User agent or device metadata direction

Plain refresh tokens must not be stored.

## Planned API Endpoints

Initial endpoint direction:

| Method | Path | Purpose |
|---|---|---|
| `POST` | `/api/v1/auth/register` | Register a new account |
| `POST` | `/api/v1/auth/login` | Authenticate and issue tokens |
| `POST` | `/api/v1/auth/refresh` | Rotate refresh token and issue a new access token |
| `POST` | `/api/v1/auth/logout` | Revoke the active refresh token |
| `GET` | `/api/v1/auth/me` | Return authenticated identity claims |

Endpoint details should be refined when the backend service is implemented.

The planned OpenAPI contract is tracked in [openapi/auth-service.yaml](../../openapi/auth-service.yaml).

## Data Ownership

Primary storage direction: PostgreSQL.

Owned tables should cover:

- Users for identity-level account records
- Credentials
- Refresh tokens
- Roles
- Permissions
- Authentication audit records

Redis may be introduced later for short-lived token or rate-limiting workflows where justified.

## Security Requirements

The first implementation should:

- Hash passwords with a strong adaptive password hashing algorithm
- Never store plaintext passwords or refresh tokens
- Rotate refresh tokens
- Revoke refresh tokens on logout
- Avoid sensitive domain data in access tokens
- Return generic credential failure messages
- Validate input at API boundaries
- Log security events without leaking secrets
- Keep default local credentials out of production configuration

## Published Events

Potential Auth Service events:

- `UserRegistered`
- `UserLoggedIn`
- `UserLoggedOut`
- `RefreshTokenRotated`
- `UserDeactivated`
- `SecurityEventCreated`

Events should avoid credentials, tokens, and unnecessary personal data.

## Testing Expectations

Initial tests should cover:

- Registration validation
- Password hashing behavior
- Login success and failure
- Access token claim generation
- Refresh token rotation
- Logout token revocation
- Unauthorized access behavior
- Security-sensitive error responses

Integration tests should be added when PostgreSQL persistence is implemented.

## Open Questions

- Exact token expiration values
- Email verification timing
- Password reset scope for MVP
- Whether roles are simple enums initially or database-backed from the start
- Initial rate-limiting approach

These decisions should be made during Auth Service implementation, not guessed too early.
