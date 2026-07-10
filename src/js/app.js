import Keycloak from './keycloak.js';

const env = window.__ENV__ ?? {};

const keycloak = new Keycloak({
  url: env.KEYCLOAK_URL,
  realm: env.KEYCLOAK_REALM,
  clientId: env.KEYCLOAK_CLIENT_ID,
});

const statusEl = document.getElementById('status');
const loginBtn = document.getElementById('login');
const logoutBtn = document.getElementById('logout');

function render(authenticated) {
  statusEl.textContent = authenticated
    ? `Logged in as ${keycloak.tokenParsed?.preferred_username ?? 'unknown user'}`
    : 'Not logged in.';
  loginBtn.hidden = authenticated;
  logoutBtn.hidden = !authenticated;
}

loginBtn.addEventListener('click', () => keycloak.login());
logoutBtn.addEventListener('click', () => keycloak.logout());

try {
  const authenticated = await keycloak.init({ onLoad: 'check-sso' });
  render(authenticated);
} catch (error) {
  console.error('Keycloak init failed', error);
  statusEl.textContent = 'Failed to initialize Keycloak.';
}
