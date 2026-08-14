# Frontend Local Integration Guide

This guide explains how to run the current NutriCore backend and frontend together without needing to understand the internal microservice topology.

## Mental Model

- `nutricore-platform` starts and connects the backend services.
- `nutricore-frontend` runs the React application.
- The frontend calls only API Gateway at `http://localhost:8080`.
- API Gateway validates protected requests and routes them to the correct service.

## Prerequisites

Install:

- Git
- Docker Desktop with Docker Compose
- Node.js 20 or newer
- pnpm 10 or newer
- JDK 21 (Java 21) — required to build the backend service jars. You do not need a separate Maven install: each service ships the `mvnw` wrapper.
- Bash through Git Bash, WSL, Linux, or macOS

Docker Desktop must be running before starting the stack.

> **macOS + Homebrew.** The `openjdk@21` formula is keg-only and is not added to PATH automatically. Export `JAVA_HOME` before building the jars (path shown for Apple Silicon; on Intel use `/usr/local/opt/...`):
>
> ```bash
> export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
> export PATH="$JAVA_HOME/bin:$PATH"
> ```

## Required Folder Layout

Clone the repositories next to each other:

```text
NutriCore/
├── nutricore-platform
├── nutricore-api-gateway
├── nutricore-auth-service
├── nutricore-user-service
└── nutricore-frontend
```

The repositories stay separate. `nutricore-platform` is the local orchestration entry point.

## Build the Backend Services (before the first start)

The three Java service Dockerfiles are single-stage — they only copy a prebuilt jar from `target/` (`COPY target/….jar app.jar`). Build the jars for all three services before the first start, and again after any backend code change. `start-local.sh` does **not** do this for you.

```bash
cd nutricore-auth-service && ./mvnw -DskipTests package && cd ..
cd nutricore-user-service && ./mvnw -DskipTests package && cd ..
cd nutricore-api-gateway && ./mvnw -DskipTests package && cd ..
```

Each service should then contain `target/nutricore-*-0.0.1-SNAPSHOT.jar`. Only after that continue to the start step.

## One-Command Start

From the platform repository:

```bash
./frontend/start-local.sh
```

The script:

1. Validates the required repositories and tools.
2. Creates a local platform `.env` from `.env.example` when needed.
3. Builds and starts PostgreSQL, Auth Service, User Service, and API Gateway.
4. Waits for API Gateway health.
5. Installs frontend dependencies when `node_modules` is missing.
6. Starts Vite in the foreground.

Open:

```text
Frontend: http://localhost:5173
Gateway:  http://localhost:8080
Health:   http://localhost:8080/internal/health/services
```

Press `Ctrl+C` to stop Vite. Stop the backend separately:

```bash
docker compose down
```

Run that command from `nutricore-platform`.

## Local Demo Login

The default local-only demo account is configured in `.env.example`:

```text
Email:    nutritionist@nutricore.local
Password: local-demo-password
```

Never use these credentials outside local development.

## Frontend Configuration

The frontend API base URL is supplied by the startup script:

```env
VITE_API_BASE_URL=http://localhost:8080
```

All protected requests must include:

```http
Authorization: Bearer <accessToken>
```

For the current contract and supported flows, see [ENDPOINTS.md](ENDPOINTS.md).

## Recommended Integration Order

1. Login
2. Current user (`/auth/me`)
3. Protected routes
4. Dashboard summary
5. Dashboard clients and client details
6. Upcoming appointments
7. Activity and recent notes
8. Token refresh and logout edge cases

Keep meal plans, messenger, notifications, appointment commands, and Client Portal as placeholders for now.

## Troubleshooting

### `localhost:5173` refuses the connection

The Vite frontend is not running. Run `./frontend/start-local.sh` again.

If the script cannot find Node.js or pnpm, verify them in the same Git Bash terminal:

```bash
node --version
pnpm --version
```

### Build fails with `COPY target/….jar: no such file or directory`

The backend service jars are not built. Run the [Build the Backend Services](#build-the-backend-services-before-the-first-start) step for all three services, then run `./frontend/start-local.sh` again.

If `./mvnw` cannot find Java or complains about the version, verify JDK 21 in the same terminal:

```bash
java -version
```

### Gateway health does not become ready

Check containers:

```bash
docker compose ps
docker compose logs api-gateway auth-service user-service postgres
```

### A repository is reported as missing

Make sure all five repositories use the sibling layout shown above, or set a custom frontend location:

```bash
FRONTEND_DIR=/path/to/nutricore-frontend ./frontend/start-local.sh
```

Use a different frontend port only when necessary:

```bash
FRONTEND_PORT=5174 ./frontend/start-local.sh
```

Remember to allow the matching origin in Gateway CORS.

### Browser reports a CORS error

Confirm the frontend origin is `http://localhost:5173`. Gateway CORS support must allow this exact origin. Do not bypass CORS by calling individual services directly.

### A teammate cannot access your `localhost`

`localhost` always refers to the teammate's own computer. Each developer runs the stack locally until a shared HTTPS development environment is available.
