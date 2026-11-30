# Set up the Hub in ChatGPT Projects

ChatGPT uses Project instructions to guide how it handles requests in that Project, and Project sources as reference material. The Hub reference is a searchable library; uploading it does not install native Agent Skills or automatically apply every skill.

The reference also contains the complete working rules in Vietnamese and English at [`integrations/chatgpt/WORKING_RULES.md`](../integrations/chatgpt/WORKING_RULES.md). The short Project instructions tell ChatGPT to read relevant skills and follow the rules. Both language sections express the same policy; the required response language remains Vietnamese.

1. Create or open a ChatGPT Project and choose its privacy settings.
2. Paste [`integrations/chatgpt/PROJECT_INSTRUCTIONS.md`](../integrations/chatgpt/PROJECT_INSTRUCTIONS.md) into the Project instructions field. It tells ChatGPT to choose the smallest relevant skill and consult only the needed sections of the reference.
3. Upload [`releases/chatgpt/universal-skill-hub-chatgpt-reference.md`](../releases/chatgpt/universal-skill-hub-chatgpt-reference.md) as a Project source. Keep the ZIP as the complete distribution/archive bundle.
4. To confirm setup, ask ChatGPT to use the Hub catalog to identify the smallest relevant skill for a task, then help with it.
5. After updating the Hub, rerun `scripts/export-chatgpt.ps1` and replace the source file in the Project. GitHub does not synchronize uploaded Project sources automatically.

Use account Custom Instructions for preferences that should apply across ChatGPT chats. Project Instructions apply within the Project. See [upload formats and limits](https://help.openai.com/en/articles/8555545-uploading-files-and-audio-to-chatgpt) and [Projects](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
