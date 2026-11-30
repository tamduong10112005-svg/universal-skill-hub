# Universal Skill Hub setup page

Static Vietnamese setup page for the Hub. It is designed for GitHub Pages and can also be previewed by opening `index.html` locally.

## Important platform behavior

- A webpage cannot silently run PowerShell or write into a user's Codex folders. The Codex card downloads a PowerShell installer; the user starts it once, and it downloads the repository and runs the existing backup/conflict-aware installer.
- A webpage cannot upload files into a user's ChatGPT Project. The user downloads the same-origin Markdown reference and adds it to their Project manually. The export script copies the generated reference into `docs/` so GitHub Pages can serve it with the browser's `download` attribute.
- The empty `.nojekyll` marker keeps GitHub Pages from transforming the downloadable Markdown file into HTML.
- This repository is currently private. Public visitors cannot download its contents or use these links until the repository owner chooses to publish it. Keep the repository private unless public distribution is intended.

## GitHub Pages

In the repository settings, choose **Pages → Deploy from a branch**, select `main` and `/docs`, then save. GitHub Pages availability and visibility depend on the repository owner's GitHub plan and privacy settings.
