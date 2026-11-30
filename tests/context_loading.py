from pathlib import Path
import hashlib, re, sys
ROOT=Path(__file__).resolve().parents[1]
errors=[]; hashes={}
skills=sorted((ROOT/'skills').glob('*/SKILL.md'))
for path in skills:
    body=path.read_text(encoding='utf-8')
    digest=hashlib.sha256(body.encode()).hexdigest()
    hashes.setdefault(digest,[]).append(str(path.relative_to(ROOT)))
    refs=re.findall(r"`(shared/[^`]+\.md)`",body)
    for ref in refs:
        if not (ROOT/ref).is_file():errors.append(f"{path.parent.name}: missing {ref}")
    if "never preload a reference directory" not in body:errors.append(f"{path.parent.name}: missing selective reference rule")
duplicates=[paths for paths in hashes.values() if len(paths)>1]
if duplicates:errors.append(f"duplicate full skill contents: {duplicates}")
if errors:
    print("CONTEXT LOADING CHECK FAILED\n"+"\n".join("- "+e for e in errors));sys.exit(1)
print(f"CONTEXT LOADING PASS: {len(skills)} skills name valid references, prohibit directory-wide preload, and have distinct full contents.")
print("LIMIT: No runtime context or token count was measured.")
