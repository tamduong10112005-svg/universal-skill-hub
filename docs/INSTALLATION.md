# Installation
Requirements: Windows 10/11, PowerShell 7, Git optional for local use, Codex installed for user-skill discovery. No GitHub CLI is required for install.

Run from the repository: `pwsh -File .\scripts\validate-skills.ps1`, then `pwsh -File .\scripts\install-codex.ps1`. The installer discovers `CODEX_HOME` or `%USERPROFILE%\.codex` as the configuration home, prefers `%USERPROFILE%\.agents\skills` when present, and falls back to an existing `CODEX_HOME\skills` legacy directory. It backs up existing Hub targets and refuses to overwrite differing Hub-named folders. Reload Codex and inspect available skills; copied files alone do not prove host discovery. See https://developers.openai.com/api/reference/cli.
