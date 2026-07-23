# OIDC Demo App

Shows the decoded access token and ID token payloads, and the UserInfo response, for the currently logged-in user, obtained via Keycloak.

Example Docker Compose entry:
```yaml
services:
  oidc-demo:
    image: ghcr.io/dasniko/oidc-demo-public:latest
    environment:
      KEYCLOAK_URL: https://keycloak:8443
      KEYCLOAK_REALM: demo
      KEYCLOAK_CLIENT_ID: oidc-demo
    ports:
      - "8080:8080"
```

If the app sits behind a reverse proxy under a URL prefix (e.g. `https://example.com/oidc-demo/`) and you're not sure whether that proxy strips the prefix before forwarding, set `BASE_PATH` (e.g. `BASE_PATH: /oidc-demo`). The container then answers at both `/` and the prefix at once, so it works either way.
