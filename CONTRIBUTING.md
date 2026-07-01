# Contributing to dev-bg

Thank you for your interest in contributing to dev-bg! This document provides guidelines and instructions for contributing to the project.

## How to Contribute

### Reporting Issues

If you find a bug or have a feature request, please open an issue on GitLab:

- https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/issues

When reporting issues, please include:

- PowerShell version (`$PSVersionTable.PSVersion`)
- Windows version
- Steps to reproduce the issue
- Expected behavior vs. actual behavior
- Any error messages or screenshots

### Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes following the coding standards below
4. Test your changes thoroughly
5. Commit your changes with clear messages
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Merge Request on GitLab

## Coding Standards

### PowerShell Style

- Follow PowerShell best practices and PSScriptAnalyzer rules
- Use meaningful function and parameter names
- Keep functions small and focused on a single responsibility
- Include comment-based help for all functions
- Use proper error handling with try/catch blocks
- Avoid Write-Host in production code (use Write-Verbose, Write-Warning, or Write-Error instead)

### Code Structure

- Place core logic in `script/dev-bg.ps1`
- Keep the installer (`install.ps1`) simple and focused on installation only
- Maintain backward compatibility when possible

### Documentation

- Update README.md for user-facing changes
- Update CHANGELOG.md for version changes
- Add comments to complex logic sections

## Testing

Since this is a PowerShell script project, testing is primarily manual:

1. Test installation on a clean PowerShell environment
2. Test all commands: `start`, `stop`, `remove`, `list`
3. Test with various Node.js projects (Next.js, React, Vue, etc.)
4. Verify HMR functionality works correctly
5. Test on different PowerShell versions (5.1, 6+, 7+)

## Development Workflow

To develop locally:

1. Clone the repository
2. Navigate to the `script` directory
3. Dot-source the script: `. .\dev-bg.ps1`
4. Test your changes
5. When satisfied, commit and push

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

## Questions?

If you have questions about contributing, please open an issue on GitLab for discussion:

- https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/issues
