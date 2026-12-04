# Changelog

## Unreleased
- Added cli-hub-meta-skill (39th skill) from HKUDS/CLI-Anything (Apache 2.0) for discovering and installing agent-native CLIs via CLI-Hub; install guide in docs/CLI_HUB_META_SKILL.md for Codex, DeepSeek and Dola.
- Added graphify skill (38th skill) with a 5,000-line / 50-file threshold for codebase knowledge graphs.
- Added fast-path execution (leanrea style) to the working rules (DeepSeek, Codex, ChatGPT) and README.
- Enriched ui-ux-designer with a visual design system adapted from UI/UX Pro Max (MIT).
- Regenerated the ChatGPT Project reference (releases/chatgpt/ and docs/) to include all 39 skills and the updated working rules.
- Fixed skill counts (36 → 39) in tests/validate_hub.py and scripts/export-chatgpt.ps1; the validator now checks the 36 core skills fully and the 3 additional skills lightly.

## 2.1.0 - 2026-12-02
- Added DeepSeek Harness and DeepSeek-TUI integration (integrations/deepseek, docs/DEEPSEEK_SETUP.md); install by copying skills/ into ~/.dsh/skills or ~/.deepseek/skills.
- Added tiet-kiem-token skill (37th skill) for concise Vietnamese answers that save tokens.
- Updated the GitHub Pages site (docs/) with a DeepSeek card and 37 skills.

## 2.0.0 - 2026-11-30
- Initial complete Universal Skill Hub architecture with 36 skills.
- Added Codex and ChatGPT Projects integration materials, validation, backup, sync, and export scripts.
- Initial private GitHub repository integrated after fetching its existing PolyForm license, notice, and README history; local MIT license excluded.
