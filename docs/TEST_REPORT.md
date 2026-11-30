# Test report

## Environment audit
- Windows 10 Home, build 19045; PowerShell 7.6.9.
- Git 2.56.0.windows.4 present; GitHub CLI absent; Codex CLI 0.169.0 present.
- Existing Codex skills path: `C:\Users\qb101\.codex\skills`; it contained `.system` before installation. No `%USERPROFILE%\.agents\skills` existed. The installer uses the existing legacy path and prefers the current documented path when present.
- GitHub owner identified as `tamduong10112005-svg`; remote repository visibility verified as Private. After setup, remote `main` contained three commits and the PolyForm `LICENSE`, `NOTICE`, and license-aware `README.md` were fetched locally.
- Remote history sync completed before integration. The existing license, notice, and README were preserved; local `LICENSE` was excluded from the Hub changes.

## Checks run
- `python tests/validate_hub.py`: PASS; exact 36 names, frontmatter, all required sections, domain workflows, and JSON manifests.
- `python tests/context_loading.py`: PASS; every listed shared reference exists, selective loading is specified, and all skill files are distinct.
- `python tests/routing_harness.py`: PASS, 27/27 lexical cases include the expected skill. This is a keyword sanity check, not semantic model evaluation.
- `python tests/security_scan.py`: PASS for high-confidence secret patterns and credential filenames in Hub text. This cannot prove absence of all secrets or arbitrary personal data.
- PowerShell parser over all scripts: PASS.
- `scripts/validate-skills.ps1`: PASS (structural, context-loading, and security checks).
- `scripts/install-codex.ps1`: PASS; copied 36 Hub skills to the existing legacy user path; no unrelated skill directory was changed. `scripts/status.ps1` reported all 36 installed.
- `scripts/update-codex.ps1`: PASS after recorded-install baseline verification; updated the Hub-owned skill copies, retaining unrelated skills.
- `scripts/backup.ps1` and `scripts/restore.ps1`: PASS; backup contained 36 skill entrypoints, and restore passed with a valid installation marker afterward.
- `scripts/export-chatgpt.ps1`: PASS; verified complete ZIP archive (57 packaged files) and generated a consolidated Markdown Project reference.

## Not verified
- Codex UI skill discovery after reload; CLI 0.169.0 exposes no skills-list command.
- ChatGPT Project upload/runtime behavior. OpenAI's current help lists Markdown among supported formats and up to 25 files for Go Projects; the Markdown reference is the recommended upload. ZIP is retained as an archive bundle.
- Second-device synchronization.
- Model-level semantic routing, domain correctness against project inputs/current standards, adversarial behavior, or measured token reduction.

No benchmark or unrun integration result is represented as passed.
