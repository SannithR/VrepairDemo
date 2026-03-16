import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { login } from '../api/loginApi';
export function Login() {
  const [userId, setUserId] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError('');
    if (!userId.trim()) {
      setError('Please enter user.');
      return;
    }
    if (!password.trim()) {
      setError('Please enter password.');
      return;
    }
    setLoading(true);
    try {
      const result = await login(userId, password);
      if (result.success) {
        navigate('/main');
      } else {
        setError(result.message || 'Login failed');
      }
    } catch (err) {
      setError(err.message || 'Unexpected error occurred');
    } finally {
      setLoading(false);
    }
  };

  const handleClear = () => {
    setUserId('');
    setPassword('');
    setError('');
  };

  return (
    <div className="login-page">
      <div className="login-container">
        <div className="login-banner">
          <h1>Welcome to vRepair</h1>
        </div>
        <div className="login-form-wrap">
          <form onSubmit={handleSubmit} className="login-form">
            <p className="login-prompt">Please enter your VZID to login.</p>
            <div className="login-row">
              <label htmlFor="UserId">user:</label>
              <input
                id="UserId"
                name="UserId"
                type="text"
                value={userId}
                onChange={(e) => setUserId(e.target.value)}
                maxLength={8}
                autoComplete="username"
              />
            </div>
            <div className="login-row">
              <label htmlFor="Password">password:</label>
              <input
                id="Password"
                name="Password"
                type="password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                maxLength={15}
                autoComplete="current-password"
              />
            </div>
            <div className="login-actions">
              <button type="submit" disabled={loading} className="login-btn login-btn-primary">
                Login
              </button>
              <button type="button" onClick={handleClear} className="login-btn">
                Clear
              </button>
            </div>
            {error && (
              <div className="login-error" role="alert">
                {error}
              </div>
            )}
            <div className="login-links">
              <a href="#">Forgot Password?</a> | <a href="#">Change password?</a> |{' '}
              <a href="#">What is My VZID?</a>
            </div>
          </form>
        </div>
        <footer className="login-footer">
          &copy; Copyright 2010 Verizon. All rights reserved.
          <br />
          <br />
          NOTICE: PROPRIETARY SYSTEM
          <br />
          This system is intended to be used solely by authorized users in the course of legitimate
          corporate business.
        </footer>
      </div>
    </div>
  );
}
