# Use the Hub in ChatGPT Projects

ChatGPT Projects has separate places for instructions and source files. They serve different purposes:

- **Custom Instructions** set your preferred response style across ChatGPT chats. Add the Hub's concise style rules there if you want them to apply outside this Project too.
- **Project instructions** tell ChatGPT how to work in this Project: select the smallest relevant Hub skill and consult only that section of the source library.
- **Sources** provide the catalog and full skill/reference text. Uploading a source does not install native Agent Skills or by itself make ChatGPT follow every skill.

The reference includes `WORKING_RULES.md` in Vietnamese and English. These are the full rules; the short Project instructions direct ChatGPT to consult the relevant skill and apply them.

## Setup

1. Create or open a ChatGPT Project and choose its privacy settings.
2. Paste `PROJECT_INSTRUCTIONS.md` into the Project instructions field.
3. Upload `releases/chatgpt/universal-skill-hub-chatgpt-reference.md` as a Project source. Keep instructions in the instruction field. The `.zip` is the complete distribution/archive bundle; the Markdown file is the source intended for Project use.
4. Try a task-specific request, or ask: “Use the Hub catalog to select the smallest relevant skill for this task. Tell me which skill you selected, then help with the task.”
5. When the Hub changes, rerun `scripts/export-chatgpt.ps1` and replace the uploaded Markdown source with the newly generated file. GitHub does not synchronize Project sources automatically.

See [supported file formats and upload limits](https://help.openai.com/en/articles/8555545-uploading-files-and-audio-to-chatgpt) and [Projects](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
