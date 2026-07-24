# Security Bootstrap Limitations

This document records the current security bootstrap state and the next security work required before real authentication is considered usable.

## Current Status

Spring Security may be present in early service experiments with default or minimally configured behavior.

Default Spring Security credentials are acceptable only as a temporary local bootstrap during service setup. They are not acceptable for committed service configuration, shared environments, demos, staging, or production.

## Why This Matters

Default security behavior is useful for proving that a Spring Boot application starts with protected routes. It is not a product authentication system.

Keeping this distinction explicit prevents the repository from implying that NutriCore already has:

- Real user authentication
- Role-based access control
- Refresh token rotation
- Session management
- Production-ready credential handling
- Domain relationship authorization

## Temporary Local Rules

During early local work:

- Default credentials must not be documented as product credentials
- Real secrets must not be committed
- `.env.example` may contain safe placeholder values only
- `.env` must stay ignored by Git
- Any temporary credential must be easy to replace before review
- Pull requests must call out security shortcuts clearly

## Required Before Auth Is Usable

Before NutriCore treats authentication as implemented, the Auth Service must provide:

- Explicit credential storage model
- Strong password hashing
- Login endpoint
- Access token issuing
- Refresh token rotation
- Logout or refresh token revocation
- Basic role model
- Generic authentication failure responses
- Security event logging direction
- Tests for success, failure, and token lifecycle behavior

## Default Credential Replacement

The first Auth Service implementation should replace default Spring Security credentials with application-owned configuration.

Expected direction:

- Use environment variables for local bootstrap values
- Fail safely when required security configuration is missing outside local development
- Avoid committing generated passwords or tokens
- Keep secret values out of logs
- Document local-only setup in the service repository

## Review Checklist

Before merging security-related work, check:

- [ ] No real secrets are committed
- [ ] Default credentials are removed or explicitly local-only
- [ ] Authentication behavior is documented honestly
- [ ] Error messages do not leak credential state
- [ ] Token or password values are never logged
- [ ] Tests cover unauthorized access
- [ ] Documentation does not claim planned security as implemented

## Related Documents

- [Security Model](security-model.md)
- [Auth Service Implementation Plan](../services/auth-service-plan.md)
- [Auth Service MVP Implementation Plan](../services/auth-service-mvp-plan.md)
