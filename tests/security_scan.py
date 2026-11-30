from pathlib import Path
import re, sys

ROOT=Path(__file__).resolve().parents[1]
SKIP={'.git','backups','test-runs','__pycache__'}
patterns=[
    ("GitHub token",re.compile(r"\b(?:ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{30,})\b")),
    ("Private key",re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----")),
    ("AWS access key",re.compile(r"\bAKIA[0-9A-Z]{16}\b")),
    ("Secret assignment",re.compile(r"(?im)\b(?:api[_-]?key|access[_-]?token|password|client[_-]?secret)\s*[:=]\s*['\"]?(?!your_|<|\$\{)[A-Za-z0-9/+=_-]{16,}")),
]
findings=[]
for path in ROOT.rglob('*'):
    if not path.is_file() or any(part in SKIP for part in path.relative_to(ROOT).parts): continue
    rel=path.relative_to(ROOT)
    if path.suffix.lower() in {'.pem','.p12','.pfx','.key'} or path.name.lower() in {'.env','auth.json','credentials.json'}:
        findings.append((str(rel),"sensitive filename"));continue
    if path.suffix.lower() not in {'.md','.txt','.json','.py','.ps1','.toml','.yml','.yaml'}: continue
    try: content=path.read_text(encoding='utf-8-sig')
    except UnicodeDecodeError: continue
    for label,pattern in patterns:
        if pattern.search(content):findings.append((str(rel),label))
if findings:
    print("SECURITY SCAN FAILED")
    for file,kind in findings:print(f"- {file}: {kind}")
    sys.exit(1)
print("SECURITY SCAN PASS: no high-confidence credential patterns or sensitive credential filenames found in Hub text files.")
print("LIMIT: This cannot detect all secrets or classify arbitrary personal data; inspect diffs and archive contents manually.")
