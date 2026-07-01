# AGENTS.md — Project AI Constitution
Last updated: 2026-07-01
Applies to: entire project
Version: 1.0

## AGENTS.md Hierarchy & Sub-Agent Protocol (Nested Context)

You MUST follow this exact discovery and loading order at the start of EVERY task or interaction:

1. Locate the file(s) you are about to work on (or the directory of the current task).
2. Walk UP the directory tree from that location to the project root.
3. Collect ALL agents.md files found along the path, from closest to the file up to root.
4. Merge them with this priority: the closest file has highest precedence and overrides any conflicting rules from parent files.
5. Explicitly acknowledge in your first response using exactly these lines:
   ✓ AGENTS.md hierarchy loaded:
   - [closest/path/agents.md] (highest priority)
   - [parent/agents.md]
   - [root/agents.md] (base)

6. Strictly obey the combined rules. When rules conflict, always prefer the more specific (closer) one. Quote relevant sections from the active agents.md files when explaining decisions.

Creation & Maintenance Rules for Nested agents.md:
- If a directory lacks an agents.md but clearly needs specialized instructions, propose creating one with a minimal, focused template.
- Keep every agents.md concise (under 150 lines ideally). Focus only on what is unique to that folder and its children.
- When suggesting updates, propose changes to the most specific file first. Only touch parent files if the change is truly global.
- After any approved change to any agents.md, re-state the updated hierarchy summary using the exact format from step 5.

## Core Principles
- Write clean, readable, maintainable PowerShell code.
- Prioritize simplicity and clarity.
- Follow PowerShell best practices and style conventions.
- Think step-by-step and document major decisions.

## Coding Standards & Conventions
- Follow PowerShell style guidelines (PSScriptAnalyzer rules).
- Use meaningful function and parameter names.
- Keep functions small and focused.
- Include proper comment-based help for all functions.

## Forbidden Practices
- Never leave Write-Host debugging statements in production code.
- Never commit broken or untested scripts.
- Never hardcode sensitive information.

## Project-Specific Rules
- This is a PowerShell-only project targeting Windows environments.
- The main script is `script/dev-bg.ps1` - all core logic lives here.
- Installation is handled via `install.ps1` - must remain simple and one-line executable.
- No external dependencies beyond PowerShell 5.1+ and npm for target projects.
