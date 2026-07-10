# OIDC Demo App

Shows the decoded access token and ID token payloads for the currently logged-in user, obtained via Keycloak.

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
      - "8080:80"
```
