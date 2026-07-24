# Nutritionist Dashboard Backend Contract

This document defines the first backend contract direction for the nutritionist dashboard.

The frontend may use temporary hardcoded data while the backend is planned and implemented. This contract describes the backend surface the dashboard should eventually connect to. It does not mean the endpoints are already implemented.

## Current Status

The dashboard backend contract is planned.

The first implementation should focus on read-oriented MVP data for nutrition professionals.

## Dashboard Goals

The first dashboard should help a nutrition professional quickly understand:

- How many active clients they manage
- Which clients need attention
- Upcoming appointments
- Recent client progress updates
- Draft or active nutrition plans
- Recent notes and communication activity

The dashboard should support work prioritization, not analytics-heavy reporting in the first version.

## Data Ownership

The dashboard should aggregate data from domain services without becoming the source of truth.

Planned ownership:

| Data | Source of truth |
|---|---|
| Professional profile | User Service |
| Client profile and relationship | User Service |
| Nutrition plans and progress | Nutrition Service |
| Appointments | Scheduling Service |
| Notes | Nutrition Service |
| Messages | Chat Service |
| Notifications | Notification Service |

Early implementation may use direct module calls or simple HTTP calls depending on where the first backend is built. Direct cross-service database access should be avoided.

## Planned Endpoint Direction

Initial endpoint direction:

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/api/v1/dashboard/nutritionist/summary` | Return dashboard counters and high-priority status |
| `GET` | `/api/v1/dashboard/nutritionist/clients` | Return a compact client list for the dashboard |
| `GET` | `/api/v1/dashboard/nutritionist/activity` | Return recent dashboard activity |
| `GET` | `/api/v1/dashboard/nutritionist/appointments` | Return upcoming appointments |

The endpoint owner can be refined once the backend implementation shape is chosen. If a dedicated dashboard read model is introduced later, it should remain read-oriented and avoid owning transactional domain data.

## Summary Response Shape

Suggested response:

```json
{
  "professionalId": "professional-123",
  "activeClients": 12,
  "clientsNeedingAttention": 3,
  "upcomingAppointmentsToday": 2,
  "draftPlans": 4,
  "unreadMessages": 5,
  "generatedAt": "2026-07-24T10:00:00Z"
}
```

Counters should be safe to show only after authorization verifies the professional identity.

## Client List Item Shape

Suggested item:

```json
{
  "clientId": "client-123",
  "displayName": "Jane Example",
  "status": "ACTIVE",
  "lastProgressUpdateAt": "2026-07-23T18:30:00Z",
  "activePlanId": "plan-123",
  "nextAppointmentAt": "2026-07-25T09:00:00Z",
  "attentionReason": "PROGRESS_STALE"
}
```

Use stable identifiers and status values. Avoid sending private health detail unless the dashboard view explicitly needs it.

## Activity Item Shape

Suggested item:

```json
{
  "id": "activity-123",
  "type": "PROGRESS_UPDATED",
  "clientId": "client-123",
  "occurredAt": "2026-07-23T18:30:00Z",
  "summary": "Progress updated"
}
```

Activity summaries should be short and safe for a dashboard list. Detailed records should be fetched from the owning domain endpoint.

## Access Control

Dashboard access must enforce:

- Authenticated nutrition professional identity
- Role check for nutrition professional access
- Professional-client relationship validation before showing client-related data
- No access to clients outside the professional's assigned relationships

If resource existence would reveal sensitive information, return `404` rather than `403`.

## MVP Boundaries

Included in MVP direction:

- Dashboard summary counters
- Compact assigned client list
- Upcoming appointments
- Recent progress and plan activity
- Basic unread communication count direction

Out of scope for the first dashboard contract:

- Cross-professional analytics
- Revenue metrics
- AI-generated recommendations
- Full text search
- Real-time dashboard updates
- Historical reporting dashboards

## Testing Expectations

When implemented, tests should cover:

- Professional can see only assigned client data
- Client users cannot access nutritionist dashboard endpoints
- Empty dashboard state
- Pagination or limits for list endpoints
- Stable response shape for frontend integration
- Error response format from the API guidelines

## Open Questions

- Whether the first backend exposes dashboard endpoints from a dedicated module or through domain-specific endpoints
- Exact frontend card order and required fields from the final dashboard wireframes
- Whether dashboard activity should be event-backed from the beginning or assembled from domain reads
