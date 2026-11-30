# Sync guide

Repository: `https://github.com/tamduong10112005-svg/universal-skill-hub.git` (private). Its existing `main` history was fetched locally before the Hub changes were integrated. Three existing commits and the PolyForm `LICENSE`, `NOTICE`, and `README.md` were preserved.

On another device, clone the repository and run `scripts/install-codex.ps1`. For each update, fetch remote state first, inspect local changes, back up installed Hub skills, and fast-forward only. Stop on conflicts and resolve by comparing both versions; never force-push or replace the license/notice files. Then run `scripts/update-codex.ps1` and `scripts/status.ps1`. Keep project knowledge-base data outside this repository.

A second-device sync has not been tested.
