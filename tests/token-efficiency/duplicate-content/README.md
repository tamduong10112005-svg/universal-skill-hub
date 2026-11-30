# Duplicate content check

The ChatGPT export hashes included files and reports identical-content duplicates. Shared methods are kept in `shared/`; skill files reference them by path instead of copying their full text. Safety and stop rules are repeated where each skill must remain independently usable.
