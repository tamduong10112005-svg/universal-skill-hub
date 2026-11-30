# Troubleshooting

- **Codex not found:** install Codex or pass an explicit valid Codex home; script will not guess another product path.
- **Permission denied:** choose a writable user skills directory and rerun; inspect the logged error.
- **Skill not discovered:** confirm `skills/<name>/SKILL.md`, valid frontmatter, then reload the host.
- **GitHub CLI missing:** use the connected GitHub app or install GitHub CLI through its official channel; no publishing is attempted here.
- **Export fails:** validate the catalog and ensure the release destination is writable.
- **Hub skill conflicts:** the installer creates a persistent backup under `CODEX_HOME/backups` (normally `%USERPROFILE%\.codex\backups`) before asking what to do. It replaces only Hub-named skill folders after you type `REPLACE`; pressing Enter cancels and keeps the existing folders. Other skill folders are untouched.
