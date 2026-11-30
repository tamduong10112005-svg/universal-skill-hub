# Quick start
1. Create a ChatGPT Project and choose its privacy settings.
2. Paste `PROJECT_INSTRUCTIONS.md` into Project instructions.
3. Upload `releases/chatgpt/universal-skill-hub-chatgpt-reference.md` as the knowledge source. The `.zip` is the complete distribution/archive bundle; upload the Markdown file to the Project because OpenAI lists Markdown among supported text formats and ChatGPT Go Projects allow up to 25 files. Keep the instruction field separate.
4. Ask a task-specific question. The Project uses the catalog to select relevant expertise and asks for essential missing information.
5. When the Hub changes, rerun `scripts/export-chatgpt.ps1` and manually replace the uploaded Markdown file. Private GitHub is not synchronized automatically.

See [supported file formats and upload limits](https://help.openai.com/en/articles/8555545-uploading-files-and-audio-to-chatgpt) and [Projects](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
