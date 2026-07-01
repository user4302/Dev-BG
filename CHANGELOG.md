# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.1.0] - 2026-07-01

### Changed

- Migrated from PowerShell Jobs to native Windows process management for better isolation
- Replaced Start-Job/Stop-Job with System.Diagnostics.ProcessStartInfo
- Added WMI-based process detection via command-line matching (devbg_id)
- Updated process lifecycle management to use taskkill instead of job cmdlets
- Updated README to reflect process-based architecture
- Fixed documentation references from GitHub to GitLab

## [1.0.1] - 2026-07-01

### Added

- Initial project documentation
- README with comprehensive usage guide
- CONTRIBUTING.md with contribution guidelines
- SECURITY.md with security policy
- CHANGELOG.md for version tracking

### Changed

- Added PowerShell comment-based help (.SYNOPSIS and .DESCRIPTION) to dev-bg.ps1
- Standardized Write-Host output colors for consistency
- Simplified error messages in background job management

## [1.0.0] - 2026-07-01

### Added

- Initial release of dev-bg
- Background process management for Windows PowerShell
- Support for `start`, `stop`, `remove`, and `list` commands
- Automatic package.json detection for Node projects
- Workspace-aware job naming
- One-click installer via install.ps1
- Zero external dependencies

### Features

- Zero tooling footprint - pure PowerShell implementation
- 100% hidden background processes
- HMR (Hot Module Replacement) compliant
- Simple CLI interface
- Global and local workspace management

[Unreleased]: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/compare/v1.1.0...HEAD
[1.1.0]: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/tags/v1.1.0
[1.0.1]: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/tags/v1.0.1
[1.0.0]: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/tags/v1.0.0
