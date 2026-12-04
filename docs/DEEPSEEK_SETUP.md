# Set up the Hub in DeepSeek Harness and DeepSeek-TUI

DeepSeek Harness is the official open-source DeepSeek agent. It reads Agent
Skills from skill folders; the Hub ships 38 skills (37 Hub skills plus
`tiet-kiem-token`) in the same `SKILL.md` format used by the rest of the
repository. No Codex or ChatGPT setup is involved.

## Requirements

- Node.js (to run `npx @deepseek-ai/dsh web` for Harness).
- A DeepSeek API key configured in Harness (see the Harness setup screen).
- Windows, macOS, or Linux.

## Install Harness

1. Run `npx @deepseek-ai/dsh web`.
2. Harness opens in the browser at http://127.0.0.1:3080.
3. If the terminal is closed, run the same command again to reopen it. If only
   the browser tab was closed, reopen http://127.0.0.1:3080.

## Install the Hub skills

1. Download the Hub:
   https://github.com/tamduong10112005-svg/universal-skill-hub/archive/refs/heads/main.zip
   or clone it: `git clone https://github.com/tamduong10112005-svg/universal-skill-hub.git`
2. Copy every folder inside the Hub `skills/` directory into the skills folder
   for your setup:

   | Setup | Skills folder |
   | --- | --- |
   | Harness, all projects | `~/.dsh/skills/` |
   | Harness, one project | `<project>/.dsh/skills/` |
   | DeepSeek-TUI | `~/.deepseek/skills/` |

   On Windows the global Harness folder is `C:\Users\<you>\.dsh\skills\`.
   Each skill is one folder with a `SKILL.md` file, for example
   `~/.dsh/skills/flutter-developer/SKILL.md`.
3. Reload Harness and run `/skills` to confirm 38 skills are listed.
4. Invoke a skill by name, for example `/flutter-developer` or
   `/power-protection-engineer`, then describe the task. Harness can also pick
   a skill itself from the catalog descriptions.

## Working rules

Skills load only when invoked, so the Hub working rules do not apply by
themselves. Paste `integrations/deepseek/WORKING_RULES.md` into Harness Custom
instructions (Settings, `dsh-custom-instructions` plugin) to apply them in
every session.

## Updating

Repeat the download and copy steps with the latest Hub and reload Harness.
Harness watches the skills folders, so new or changed skills are picked up on
reload. Re-copying a skill replaces it; unrelated skills in the same folder
are untouched.

## Troubleshooting

- `/skills` shows nothing: check the folder path and that each skill folder
  contains a `SKILL.md` with a `name` and `description` frontmatter block,
  then reload Harness.
- Harness does not open: the terminal running `npx @deepseek-ai/dsh web` may
  have been closed; run it again.
- A skill answers too verbosely: invoke `/tiet-kiem-token` first, or add the
  working rules to Custom instructions as above.
