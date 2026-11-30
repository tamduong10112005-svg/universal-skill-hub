# Troubleshooting

- **Codex not found:** install Codex or pass an explicit valid Codex home; script will not guess another product path.
- **Permission denied:** choose a writable user skills directory and rerun; inspect the logged error.
- **Skill not discovered:** confirm `skills/<name>/SKILL.md`, valid frontmatter, then reload the host.
- **GitHub CLI missing:** use the connected GitHub app or install GitHub CLI through its official channel; no publishing is attempted here.
- **Export fails:** validate the catalog and ensure the release destination is writable.
- **Conflicts:** back up both sides and resolve manually; never force overwrite.
