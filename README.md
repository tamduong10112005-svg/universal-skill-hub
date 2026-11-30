# Universal Skill Hub

Repository for reusable skills and supporting project resources.

## License

This project is licensed under **PolyForm Noncommercial License 1.0.0**.

You may use, study, test, modify, and distribute this software for noncommercial purposes under the license terms. Commercial use is not permitted without separate written permission from the copyright holder.

- Full license: https://polyformproject.org/licenses/noncommercial/1.0.0/
- Copyright: Dương Thành Tâm.
- SPDX-License-Identifier: `PolyForm-Noncommercial-1.0.0`

Third-party dependencies, libraries, assets, and other materials remain subject to their respective licenses. This project license does not relicense third-party materials.

## Universal Skill Hub 2.0.0

This repository contains 36 focused Agent Skills for Codex and ChatGPT Projects. Skills provide reusable methods; project-specific information belongs in a separately permissioned knowledge base.

### Repository contents

- `skills/`: 36 domain skills, including engineering and business/finance orchestrators.
- `shared/`: selectively loaded engineering, software, finance, research, automation, and business references.
- `integrations/`: Codex guidance and ChatGPT Project instructions/catalog.
- `scripts/`: PowerShell install, update, export, backup, restore, status, sync, validation, and setup utilities.
- `manifest/`: skill catalog, categories, versions, and compatibility metadata.
- `tests/`: structural, context-loading, security-pattern, routing sanity, deep-reasoning scenarios, and integration matrices.
- `docs/`: setup, security, synchronization, troubleshooting, test, and backup guidance.

### Use

For Codex, review `integrations/codex/README.md`, then run `scripts/install-codex.ps1`. For ChatGPT Projects, follow `integrations/chatgpt/QUICK_START.md` and upload the generated Markdown reference. The ZIP is the full archive bundle.

This repository license governs Hub materials only. Third-party components, libraries, assets, and other materials remain subject to their own licenses.
