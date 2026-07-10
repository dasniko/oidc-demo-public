import Keycloak from './keycloak.js';

const env = window.__ENV__ ?? {};

const keycloak = new Keycloak({
  url: env.KEYCLOAK_URL,
  realm: env.KEYCLOAK_REALM,
  clientId: env.KEYCLOAK_CLIENT_ID,
});

const usernameEl = document.getElementById('username');
const loginBtn = document.getElementById('login');
const logoutBtn = document.getElementById('logout');
const loggedOutMessage = document.getElementById('loggedOutMessage');
const tokensEl = document.getElementById('tokens');
const accessTokenPayloadEl = document.getElementById('accessTokenPayload');
const idTokenPayloadEl = document.getElementById('idTokenPayload');

function render(authenticated) {
  usernameEl.hidden = !authenticated;
  usernameEl.textContent = authenticated
    ? (keycloak.tokenParsed?.preferred_username ?? 'unknown user')
    : '';
  loginBtn.hidden = authenticated;
  logoutBtn.hidden = !authenticated;
  loggedOutMessage.hidden = authenticated;
  tokensEl.hidden = !authenticated;

  if (authenticated) {
    accessTokenPayloadEl.textContent = JSON.stringify(keycloak.tokenParsed, null, 2);
    idTokenPayloadEl.textContent = JSON.stringify(keycloak.idTokenParsed, null, 2);
  }
}

loginBtn.addEventListener('click', () => keycloak.login());
logoutBtn.addEventListener('click', () => keycloak.logout());

try {
  const authenticated = await keycloak.init({ onLoad: 'check-sso' });
  render(authenticated);
} catch (error) {
  console.error('Keycloak init failed', error);
  loggedOutMessage.textContent = 'Failed to initialize Keycloak.';
}
