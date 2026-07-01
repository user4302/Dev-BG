# Security Policy

## Supported Versions

Currently, only the latest version of dev-bg is supported with security updates.

## Reporting a Vulnerability

If you discover a security vulnerability, please report it responsibly.

**Do NOT** open a public issue for security vulnerabilities.

Instead, please:

1. Open a private issue on GitLab: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/issues
2. Use the title "Security: [brief description]"
3. Include as much detail as possible about the vulnerability
4. Provide steps to reproduce if applicable
5. Wait for a response from the maintainers

## Response Timeline

- We will acknowledge receipt of your report within 48 hours
- We will provide a detailed response within 7 days
- We will aim to release a fix within 14 days, depending on severity

## Security Best Practices

### For Users

- Only install dev-bg from the official GitLab repository
- Review the install.ps1 script before running it
- Keep your PowerShell installation updated
- Be cautious when running scripts from untrusted sources

### For Developers

- Never hardcode sensitive information (API keys, passwords, tokens)
- Validate all user inputs
- Use PowerShell's built-in security features
- Follow the principle of least privilege

## Known Security Considerations

- dev-bg requires PowerShell execution policy to allow script execution
- The installer downloads scripts from the internet - review before running
- Background jobs run with the same permissions as the user who started them
- No encryption or secure storage is implemented for job data

## Disclosure Policy

We follow responsible disclosure practices:

- Vulnerabilities are patched before public disclosure
- Credit is given to reporters in the release notes
- We coordinate with reporters on disclosure timelines
