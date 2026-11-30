# Security checks

Before publication, inspect `git status`, staged and unstaged diffs, archive contents, secrets, credentials, personal data, and `knowledge-base/`. `.gitignore` is defense in depth, not a scanner. The package export checks for obvious credential filenames; it cannot prove absence of secrets embedded in text. A human review remains required before first publication.
