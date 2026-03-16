/**
 * Login API - Same contract as JSP Login.jsp
 * POST to /spring/LoginController with UserId, Password
 * Response: "SUCCESS" (string) or error message string
 */

const APP_CONTEXT = '';

export async function login(userId, password) {
  const res = await fetch(`${APP_CONTEXT}/spring/LoginController`, {
    method: 'POST',
    credentials: 'include',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded', Accept: 'text/plain, application/json' },
    body: new URLSearchParams({ UserId: userId, Password: password }),
  });
  const text = await res.text();
  if (text === 'SUCCESS') return { success: true };
  return { success: false, message: text || 'Login failed' };
}
