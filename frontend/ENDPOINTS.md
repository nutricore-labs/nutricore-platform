# Current Frontend API Endpoints

This file is the canonical list of backend endpoints currently available to the frontend.

## Connection

| Purpose | Local URL |
|---|---|
| Frontend | `http://localhost:5173` |
| API Gateway | `http://localhost:8080` |
| Aggregated backend health | `http://localhost:8080/internal/health/services` |

The frontend must call only API Gateway. It must not call Auth Service on port `8081` or User Service on port `8082` directly.

Set the frontend base URL:

```env
VITE_API_BASE_URL=http://localhost:8080
```

## Authentication

| Method | Path | Authentication | Status |
|---|---|---|---|
| `POST` | `/api/v1/auth/register/nutritionist` | Public | Available |
| `POST` | `/api/v1/auth/login` | Public | Available |
| `POST` | `/api/v1/auth/refresh` | Refresh token in request body | Available |
| `POST` | `/api/v1/auth/logout` | Refresh token in request body | Available |
| `GET` | `/api/v1/auth/me` | Bearer access token | Available |

Login returns an access token and a refresh token. Send the access token with protected requests:

```http
Authorization: Bearer <accessToken>
```

Refresh tokens are rotated. After a successful refresh, replace both stored tokens with the new pair.

## Nutritionist Dashboard

All dashboard endpoints require a bearer access token with the `NUTRITION_PROFESSIONAL` role.

| Method | Path | Query parameters | Status |
|---|---|---|---|
| `GET` | `/api/v1/dashboard/nutritionist/summary` | None | Available |
| `GET` | `/api/v1/dashboard/nutritionist/clients` | `limit` (default `20`, max `50`) | Available |
| `GET` | `/api/v1/dashboard/nutritionist/activity` | `limit` (default `20`, max `50`) | Available |
| `GET` | `/api/v1/dashboard/nutritionist/appointments/upcoming` | `limit` (default `5`, max `20`) | Available |
| `GET` | `/api/v1/dashboard/nutritionist/notes/recent` | `limit` (default `5`, max `20`) | Available |

List responses use a response envelope:

```json
{
  "items": []
}
```

Full pagination, filtering, and client search are the next API iteration. The current API supports only `limit`.

## Clients

All client endpoints require a bearer access token with the `NUTRITION_PROFESSIONAL` role.

| Method | Path | Query parameters | Status |
|---|---|---|---|
| `GET` | `/api/v1/clients` | `limit` (default `20`, max `50`) | Available |
| `GET` | `/api/v1/clients/{clientId}` | None | Available |

## Error Handling

Auth Service and User Service use this JSON error shape:

```json
{
  "timestamp": "2026-08-08T10:00:00Z",
  "status": 401,
  "error": "Unauthorized",
  "code": "AUTHENTICATION_FAILED",
  "message": "Authentication failed.",
  "path": "/api/v1/auth/login"
}
```

Frontend behavior:

| Status | Expected behavior |
|---|---|
| `400` | Show validation feedback |
| `401` | Try refresh once; redirect to login if refresh fails |
| `403` | Show access denied |
| `404` | Show not found or an empty state |
| `409` | Show that the account already exists |
| `5xx` | Show a retryable service error |

API Gateway `401` and `403` error bodies are not yet normalized. Handle these statuses even when the body is empty or uses a default format.

## Not Available Yet

The following flows are visible in product designs but are not implemented backend contracts yet:

- Client registration and Client Portal
- Create, update, cancel, or reschedule appointments
- Meeting join links
- Create or publish meal plans
- Messenger and chat
- Notifications
- Habit, water, and progress tracking

Keep these UI actions disabled, hidden, or clearly marked as placeholders until their contracts are implemented.

## Current Browser Integration Limitation

The services work through API Gateway and can be tested with the smoke script or an API client. Browser CORS configuration for `http://localhost:5173` is the next Gateway integration task. Until it is merged, direct browser API calls may be blocked by the browser.
