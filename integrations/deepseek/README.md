# DeepSeek integration

DeepSeek Harness and DeepSeek-TUI read Agent Skills from skill folders. The Hub
ships the same 37 skills as the rest of the repository; no Codex or ChatGPT
setup is involved.

- Harness (global): copy `skills/` into `~/.dsh/skills/`
- Harness (one project): copy `skills/` into `<project>/.dsh/skills/`
- DeepSeek-TUI: copy `skills/` into `~/.deepseek/skills/`

On Windows the global folder is `C:\Users\<you>\.dsh\skills\`.

Start Harness with `npx @deepseek-ai/dsh web` (Node.js required), then check
`/skills` and invoke a skill by name, for example `/flutter-developer`.

`WORKING_RULES.md` holds the Hub working rules in Vietnamese and English.
Skills load only when invoked, so put the rules in Harness Custom instructions
(Settings, `dsh-custom-instructions` plugin) to apply them in every session.

See [QUICK_START.md](QUICK_START.md) and [DEEPSEEK_SETUP.md](../../docs/DEEPSEEK_SETUP.md).
