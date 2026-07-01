# dev-bg

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.0.2-blue.svg)](https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/releases)

A lightweight, zero-dependency PowerShell background process manager built specifically to daemonize local web development servers without floating terminal clutter on Windows.

## Why use dev-bg?

Standard process managers on Windows (like PM2) require compiling to production mode or stripping out Hot Module Replacement (HMR) to prevent persistent interactive child windows from popping open on your desktop.

`dev-bg` leverages PowerShell's native asynchronous system infrastructure to run servers completely invisibly in the background while keeping live hot-reloading functioning flawlessly in your browser.

## Features ✨

- **Zero Tooling Footprint** - No Node runtime engines or Go compilation binaries required to control your background plane
- **100% Completely Hidden** - No popping console sub-instances or interactive window focus hijacking
- **HMR Compliant** - Built entirely around active asset file watchers
- **Simple CLI** - Intuitive commands for managing background processes
- **Workspace Awareness** - Automatically detects Node projects via package.json

## Tech Stack / Built With 🛠️

- **PowerShell 5.1+** - Native Windows automation framework
- **Persistent Processes** - Background processes survive terminal closure
- **No external dependencies** - Pure PowerShell implementation

## Prerequisites

- Windows operating system
- PowerShell 5.1 or higher
- Node.js and npm (for target development projects only)
- Internet connection (for initial installation)

## Installation 📥

### Option 1: One-Click Installer (Recommended)

Run this single line in any PowerShell window to pull down the script components and map them to your system path environment automatically:

```powershell
iwr "https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/raw/main/install.ps1" | iex
```

### Option 2: Manual Clone

Clone the repository manually:

```powershell
git clone https://gitlab.com/user4302_Projects/coding/powershell/dev-bg.git
cd dev-bg
```

The installer will:

1. Create the PowerShell Scripts directory if needed
2. Download the dev-bg.ps1 script
3. Add the loader to your PowerShell profile
4. Reload your profile for immediate use

## Usage / Quick Start ⚡

### Active Workspace Syntax (Zero Arguments)

Navigate straight into any Node project root directory containing a `package.json` file:

- `dev-bg start` - Boots up `npm run dev` inside an invisible background thread named after the current folder
- `dev-bg stop` - Halts the background server for the current folder directory
- `dev-bg remove` - Halts the running process and completely wipes its diagnostic log trace from active memory history

### Targeted Operations (Explicit Parameter Strings)

Manage your development stacks globally from any file path location:

```powershell
dev-bg start "C:\path\to\your\nextjs-app"
dev-bg stop nextjs-app
dev-bg remove nextjs-app
```

### System Overview Dashboard

- `dev-bg list` - Displays a clean, structured output layout tracking every background server currently active

## Project Structure 📂

```
dev-bg/
├── script/
│   └── dev-bg.ps1       # Main background process manager script
├── install.ps1          # One-click installer
├── README.md            # This file
├── CONTRIBUTING.md      # Contribution guidelines
├── SECURITY.md          # Security policy
└── CHANGELOG.md         # Version history
```

## Configuration 🔧

No configuration files required. dev-bg uses PowerShell's native process creation and automatically:

- Names and tracks background processes after your project folder dynamically using WMI
- Detects package.json to validate Node projects
- Manages process lifecycle through a customized process tracker, allowing servers to persist when you close the terminal

## Development / Running Locally 🏗️

To test dev-bg locally without installation:

1. Clone the repository
2. Navigate to the script directory
3. Dot-source the script: `. .\dev-bg.ps1`
4. Run commands directly: `dev-bg list`

## Testing 🧪

Manual testing workflow:

1. Create a test Node project with `npm run dev` script
2. Run `dev-bg start` to launch in background
3. Verify no console windows appear
4. Run `dev-bg list` to confirm job is running
5. Test HMR by modifying source files
6. Run `dev-bg stop` to halt the process
7. Run `dev-bg remove` to clean up job history

## Building for Production 🏭

No build process required. This is a pure PowerShell script project.

## Deployment 🚀

Deployment is handled through the install.ps1 script which:

- Downloads the latest script from GitLab
- Configures PowerShell profile integration
- Requires no manual setup

## Contributing 🤝

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

For merge requests and discussions:

- Merge Requests: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/merge_requests

## License 📄

This project is licensed under the MIT License - see the LICENSE file for details.

## Support & Contact 👋

For questions, bugs, features, or security issues, open an issue on GitLab: https://gitlab.com/user4302_Projects/coding/powershell/dev-bg/-/issues

No email or direct support is provided.

## Acknowledgments 🙏

Built to solve the specific challenge of running HMR-enabled development servers on Windows without terminal clutter.
