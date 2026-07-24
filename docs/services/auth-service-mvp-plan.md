# Auth Service MVP Implementation Plan

This document breaks the first Auth Service work into implementation slices.

It is intended for the future `nutricore-auth-service` repository. The service is not implemented in this platform repository.

## Current Status

Planned, not implemented.

The MVP Auth Service should start narrow: local startup, explicit security configuration, login, access token issuing, refresh token rotation, and logout.

This document is the implementation start plan. It should become the checklist for the first pull requests in the separate `nutricore-auth-service` repository.

## Implementation Order

Recommended order:

1. Scaffold Auth Service
2. Replace default Spring Security credentials
3. Add OpenAPI contract
4. Implement login and access token issuing
5. Implement refresh token rotation
6. Implement logout and refresh token revocation
7. Add audit records for security-sensitive events

Each step should be a focused issue and pull request in the service repository.

## Slice 1: Scaffold Auth Service

Acceptance criteria:

- Spring Boot application starts locally
- Minimal package structure exists
- Health endpoint is available
- Unit test setup exists
- CI builds and runs tests
- Dockerfile builds the service image
- README documents current status honestly

Recommended commit:

```text
feat(auth): scaffold auth service
```

## Slice 2: Replace Default Spring Security Credentials

Acceptance criteria:

- No default generated password is used as the intended local auth path
- Local security configuration is explicit
- Protected endpoints return `401` without authentication
- Public endpoints are intentionally listed
- No secrets are committed
- Tests cover unauthorized access

Recommended commit:

```text
chore(auth): replace default Spring Security credentials
```

## Slice 3: Add OpenAPI Contract

Acceptance criteria:

- OpenAPI file exists in `openapi/auth-service.yaml`
- Auth endpoints are documented
- Request and response schemas are documented
- Error responses follow platform API guidelines
- Security requirements are clear

Recommended commit:

```text
docs(api): define Auth Service OpenAPI contract
```

## Slice 4: Login and Access Token Issuing

Acceptance criteria:

- Login accepts email and password
- Password validation uses a strong hashing strategy
- Failed login returns a generic error
- Successful login returns access and refresh tokens
- Access token contains minimal claims
- Tests cover success and failure paths

Recommended commit:

```text
feat(auth): implement login and access token issuing
```

## Slice 5: Refresh Token Rotation

Acceptance criteria:

- Refresh endpoint accepts refresh token
- Stored refresh token value is hashed
- Successful refresh revokes or replaces the old token
- Reuse of a revoked token is rejected
- Tests cover rotation and reuse failure

Recommended commit:

```text
feat(auth): implement refresh token rotation
```

## Data Model Direction

Initial tables:

| Table | Purpose |
|---|---|
| `users` | Identity-level account record |
| `credentials` | Password hash and credential metadata |
| `refresh_tokens` | Server-side refresh token lifecycle |
| `roles` | Role definitions |
| `user_roles` | User-to-role assignments |
| `auth_audit_events` | Security-sensitive events |

Keep user profile details in User Service, not Auth Service.

## Security Defaults

Initial defaults:

- Deny protected endpoints by default
- Keep `/actuator/health` public for local checks
- Keep registration and login public
- Require authentication for `/api/v1/auth/me`
- Avoid exposing whether an email exists
- Avoid logging passwords or tokens

## Testing Expectations

Minimum tests before the service is considered useful:

- Application context loads
- Unauthorized access is rejected
- Login fails with invalid credentials
- Login succeeds with valid credentials
- Access token includes expected minimal claims
- Refresh token is stored hashed
- Refresh token rotation invalidates the old token
- Logout revokes the active refresh token

## Out Of Scope For First Slice

- OAuth login
- Social login
- Password reset
- Email verification
- MFA
- Admin user management
- Service-to-service authentication
- RabbitMQ events

These can be added later when product and security requirements are clearer.
