#!/usr/bin/env sh
set -eu

GATEWAY_URL="${GATEWAY_URL:-http://localhost:8080}"
AUTH_DEMO_EMAIL="${AUTH_DEMO_EMAIL:-nutritionist@nutricore.local}"
AUTH_DEMO_PASSWORD="${AUTH_DEMO_PASSWORD:-local-demo-password}"

command -v curl >/dev/null 2>&1 || {
  echo "curl is required to run the local smoke test." >&2
  exit 1
}

login_response="$(curl -fsS \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"${AUTH_DEMO_EMAIL}\",\"password\":\"${AUTH_DEMO_PASSWORD}\"}" \
  "${GATEWAY_URL}/api/v1/auth/login")"

access_token="$(printf '%s' "${login_response}" | sed -n 's/.*"accessToken":"\([^"]*\)".*/\1/p')"

if [ -z "${access_token}" ]; then
  echo "Login did not return an access token." >&2
  exit 1
fi

curl -fsS \
  -H "Authorization: Bearer ${access_token}" \
  "${GATEWAY_URL}/api/v1/dashboard/nutritionist/summary" >/dev/null

echo "Local gateway/auth/dashboard smoke test passed."
