# Service Repository Template

This document defines the expected structure for future NutriCore service repositories.

The goal is to keep service repositories consistent without creating empty repositories before a service boundary is ready for implementation.

## When To Create A Service Repository

A new service repository should be created only when the service has:

- A clear business responsibility
- A documented owner boundary in the service map
- A planned implementation issue
- A first useful implementation task
- A reason to be developed outside the platform repository

Do not create service repositories only to make the organization look larger.

## Required Files

Each service repository should include:

```text
README.md
Dockerfile
.env.example
.gitignore
.github/workflows/ci.yml
src/main/
src/test/
docs/
openapi/
```

Additional files may be added when the service needs them, but the initial repository should stay small.

## README Structure

Each service README should explain:

- Service purpose
- Current implementation status
- Owned domain responsibilities
- Data ownership
- Local development commands
- API documentation location
- Test commands
- Related platform documents

The README must not claim production usage, active users, or implemented features that do not exist yet.

## CI Workflow

Each service should start with a simple GitHub Actions workflow that checks:

- Build
- Unit tests
- Formatting or static checks where configured
- Docker image build when a Dockerfile exists

CI should be useful from the first commit, but it should not include deployment steps until deployment is actually planned.

## Dockerfile

Each service should include a Dockerfile for local and future deployment workflows.

Expected direction:

- Use a small runtime image
- Avoid copying secrets into the image
- Keep build and runtime concerns separate
- Expose only the service port
- Use environment variables for configuration

## Testing Setup

Each service should include tests from the beginning.

Expected starting point:

- Unit tests for domain logic
- Web/API tests for controller behavior
- Integration tests for persistence or messaging when those dependencies are introduced

Test scope should grow with risk and implementation complexity.

## Documentation Files

Each service should include a `docs/` directory for service-specific documentation.

Expected documentation:

- Architecture notes
- Security notes
- Local development notes
- Operational notes where needed

Cross-service decisions should stay in the platform repository.

## OpenAPI

Each service with HTTP APIs should maintain OpenAPI documentation under `openapi/`.

OpenAPI definitions should describe:

- Public endpoints
- Request and response schemas
- Error responses
- Authentication requirements
- Important examples

## Java Package Direction

Java and Spring Boot services should use a package structure based on domain responsibility.

Expected direction:

```text
com.nutricore.<service>
  config
  domain
  application
  infrastructure
  api
```

The exact package structure may evolve, but service code should keep domain logic separate from transport and infrastructure concerns.

## Repository Hygiene

Each service repository should:

- Keep secrets out of version control
- Use `.env.example` for safe local defaults
- Use focused issues and pull requests
- Follow conventional commits
- Update documentation when behavior or architecture changes
- Avoid unnecessary dependencies
