# Integration test matrix

| Integration | Evidence available locally | Result |
|---|---|---|
| PowerShell syntax | Parser over scripts/*.ps1 | Locally validated |
| Codex user skill install | Actual Windows user folder | 36 copied and status-verified |
| Codex skill discovery | UI/host reload | Not verified |
| ChatGPT archive | ZIP entry/version/content checks | Verified by export script |
| ChatGPT Project upload | Requires account interaction | Not tested |
| GitHub private workflow | Authenticated `git fetch origin`; three commits found | History synced; license/notice/README preserved |
| Multi-device sync | Requires second Windows host | Not tested |
| Backup/restore | ZIP and target checks | Passed locally |
