# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability within PlannerFlow, please send an email to security@plannerflow.io. All security vulnerabilities will be promptly addressed.

Please include the following information:
- Type of issue (e.g., buffer overflow, SQL injection, cross-site scripting, etc.)
- Full paths of source file(s) related to the manifestation of the issue
- The location of the affected source code (tag/branch/commit or direct URL)
- Any special configuration required to reproduce the issue
- Step-by-step instructions to reproduce the issue
- Proof-of-concept or exploit code (if possible)
- Impact of the issue, including how an attacker might exploit the issue

## Security Best Practices

### Environment Variables & Secrets

⚠️ **CRITICAL: Never commit secrets to version control!**

1. **Never commit `.env` files** - Only `.env.example` with placeholders should be in the repo
2. **Rotate secrets regularly** - Change JWT secrets, API keys, and passwords periodically
3. **Use strong secrets** - Generate cryptographically secure random strings for:
   - `JWT_SECRET` - minimum 256 bits (32+ characters)
   - `JWT_REFRESH_SECRET` - minimum 256 bits
   - Database passwords - minimum 16 characters with mixed case, numbers, symbols

### Generating Secure Secrets

```bash
# Generate a secure random secret (Linux/Mac)
openssl rand -base64 32

# Or using Node.js
node -e "console.log(require('crypto').randomBytes(32).toString('base64'))"
```

### Database Security

1. **Use separate database users** for different environments (dev, staging, prod)
2. **Limit database permissions** - Application user should only have necessary permissions
3. **Enable SSL/TLS** for database connections in production
4. **Regular backups** with encryption at rest

### Production Checklist

Before deploying to production, ensure:

- [ ] All secrets are unique and randomly generated
- [ ] `.env` file is NOT in version control
- [ ] SSL/TLS is enabled for all connections
- [ ] CORS origins are properly configured
- [ ] Rate limiting is enabled
- [ ] Input validation is in place
- [ ] SQL injection prevention (Prisma handles this)
- [ ] XSS prevention (React handles most cases)
- [ ] CSRF protection is enabled
- [ ] Secure HTTP headers (Helmet.js)
- [ ] Password hashing uses bcrypt with appropriate rounds
- [ ] JWT tokens have reasonable expiration times
- [ ] Refresh tokens are stored securely (HTTP-only cookies)
- [ ] File upload validation and sanitization
- [ ] Logging does not expose sensitive data
- [ ] Error messages don't reveal system information

### Authentication Security

1. **Password Requirements**
   - Minimum 8 characters
   - Must contain uppercase and lowercase letters
   - Must contain at least one number
   - Consider requiring special characters

2. **Token Security**
   - Access tokens: 15-minute expiration
   - Refresh tokens: 7-day expiration
   - Refresh tokens stored in HTTP-only, secure, same-site cookies
   - Token rotation on refresh

3. **Brute Force Protection**
   - Rate limiting on auth endpoints
   - Account lockout after failed attempts
   - CAPTCHA for repeated failures

### API Security

1. **Input Validation**
   - All inputs validated with Zod schemas
   - Maximum request body size limits
   - File type and size restrictions

2. **Authorization**
   - RBAC (Role-Based Access Control)
   - Resource ownership verification
   - Multi-tenant data isolation

3. **Rate Limiting**
   - Global rate limits
   - Per-endpoint limits for sensitive operations
   - Per-user limits

### Dependency Security

1. **Regular Updates**
   ```bash
   npm audit
   npm update
   ```

2. **Vulnerability Scanning**
   - Enable Dependabot or similar
   - Review and update dependencies regularly
   - Avoid dependencies with known vulnerabilities

### Logging & Monitoring

1. **What to Log**
   - Authentication attempts (success and failure)
   - Authorization failures
   - Input validation failures
   - System errors

2. **What NOT to Log**
   - Passwords
   - JWT tokens
   - Personal Identifiable Information (PII)
   - Credit card numbers
   - API keys

3. **Monitoring**
   - Set up alerts for suspicious activity
   - Monitor for unusual patterns
   - Regular security audits

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| 1.x.x   | :white_check_mark: |
| < 1.0   | :x:                |

## Security Updates

Security patches are released as soon as possible after a vulnerability is confirmed. Subscribe to our security mailing list or watch this repository for updates.

