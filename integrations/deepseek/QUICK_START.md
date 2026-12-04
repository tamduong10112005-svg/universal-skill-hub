# Use the Hub in DeepSeek Harness

DeepSeek Harness loads a skill only when it is invoked. The catalog (name +
description) is always visible; the skill body loads on demand.

## Setup

1. Install Node.js, then start Harness: `npx @deepseek-ai/dsh web`. It opens
   at http://127.0.0.1:3080.
2. Download the Hub: https://github.com/tamduong10112005-svg/universal-skill-hub/archive/refs/heads/main.zip
   (or `git clone https://github.com/tamduong10112005-svg/universal-skill-hub.git`)
   and extract it.
3. Copy every folder inside the Hub `skills/` directory into `~/.dsh/skills/`
   (Windows: `C:\Users\<you>\.dsh\skills\`). Each skill is one folder with a
   `SKILL.md` file, for example `~/.dsh/skills/flutter-developer/SKILL.md`.
4. For DeepSeek-TUI instead, copy into `~/.deepseek/skills/`.
5. Reload Harness and run `/skills` to list the 39 installed skills.
6. Try one: `/flutter-developer`, then describe your task.
7. Optional but recommended: paste `WORKING_RULES.md` into Harness Custom
   instructions (Settings, `dsh-custom-instructions` plugin) so the Hub rules
   apply in every session instead of only when a skill is invoked.

## Updating

Repeat steps 2-3 with the latest Hub and reload Harness. Harness watches the
skills folders, so new or changed skills are picked up on reload.
