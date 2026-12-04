from pathlib import Path
import json, re, sys

ROOT = Path(__file__).resolve().parents[1]
expected = [
"engineering-orchestrator","flutter-developer","mobile-release-engineer","python-developer","database-engineer","api-developer","software-tester","ui-ux-designer","code-reviewer","plc-automation-engineer","electrical-power-engineer","autocad-assistant","bms-pccc-engineer","embedded-iot-engineer","scada-engineer","power-protection-engineer","project-manager","technical-writer","research-assistant","business-strategist","financial-analyst","accounting-manager","investment-analyst","sales-marketing-strategist","financial-planner","startup-founder-advisor","operations-manager","tax-compliance-vn","corporate-finance","risk-manager","business-intelligence","pricing-strategist","ecommerce-manager","procurement-manager","financial-modeler","business-finance-orchestrator"]
# Additional skills added after the core 36: lighter checks only (frontmatter),
# because they do not follow the core skills' 10-section structure.
additional = ["tiet-kiem-token", "graphify", "cli-hub-meta-skill"]
all_skills = expected + additional
errors=[]
found=sorted(p.name for p in (ROOT/'skills').iterdir() if p.is_dir())
if len(found)!=39: errors.append(f"Expected 39 skill folders, found {len(found)}")
if set(found)!=set(all_skills): errors.append(f"Skill folder mismatch; missing={sorted(set(all_skills)-set(found))}, extra={sorted(set(found)-set(all_skills))}")
required_sections=["## Identity and purpose","## Scope and activation","## Exclusions and safety boundaries","## Required context","## Core workflow","## Domain workflow","## Decision rules","## Reference loading and token efficiency","## Quality checklist","## Uncertainty detection and stop protocol"]
for slug in expected:
    path=ROOT/'skills'/slug/'SKILL.md'
    if not path.is_file(): errors.append(f"Missing {path.relative_to(ROOT)}"); continue
    text=path.read_text(encoding='utf-8')
    fm=re.match(r"\A---\nname: ([a-z0-9-]+)\ndescription: (.+?)\n---\n",text,re.S)
    if not fm: errors.append(f"Invalid frontmatter in {slug}")
    elif fm.group(1)!=slug: errors.append(f"Frontmatter name mismatch in {slug}")
    for section in required_sections:
        if section not in text: errors.append(f"{slug}: missing {section}")
    domain=re.search(r"## Domain workflow\n(.+?)\n## Decision rules",text,re.S)
    if not domain or len(domain.group(1).split())<18: errors.append(f"{slug}: domain workflow is missing or too generic")
    for reference in re.findall(r"`(shared/[^`]+\.md)`", text):
        if not (ROOT/reference).is_file(): errors.append(f"{slug}: broken reference {reference}")

for slug in additional:
    path=ROOT/'skills'/slug/'SKILL.md'
    if not path.is_file(): errors.append(f"Missing {path.relative_to(ROOT)}"); continue
    text=path.read_text(encoding='utf-8')
    fm=re.match(r"\A---\nname: ([a-z0-9-]+)\ndescription: (.+?)\n---\n",text,re.S)
    if not fm: errors.append(f"Invalid frontmatter in {slug}")
    elif fm.group(1)!=slug: errors.append(f"Frontmatter name mismatch in {slug}")

try:
    skills=json.loads((ROOT/'manifest/skills.json').read_text(encoding='utf-8'))
    if len(skills)!=39: errors.append("manifest/skills.json does not contain 39 skills")
    if {x['name'] for x in skills}!=set(all_skills): errors.append("manifest skills mismatch")
    categories=json.loads((ROOT/'manifest/categories.json').read_text(encoding='utf-8-sig'))
    grouped=[name for names in categories.values() for name in names]
    if len(grouped)!=39 or set(grouped)!=set(all_skills): errors.append("category manifest does not classify every skill exactly once")
    category_by_name={name:category for category,names in categories.items() for name in names}
    if any(category_by_name.get(item['name'])!=item.get('category') for item in skills): errors.append("skills.json and categories.json disagree")
    for file in ('versions.json','compatibility.json','categories.json'):
        json.loads((ROOT/'manifest'/file).read_text(encoding='utf-8'))
except Exception as e: errors.append(f"Manifest JSON error: {e}")

for script in (ROOT/'scripts').glob('*.ps1'):
    if script.stat().st_size == 0: errors.append(f"Empty script: {script.name}")
for rel in ('README.md','VERSION','CHANGELOG.md','LICENSE','AGENTS.md','integrations/chatgpt/PROJECT_INSTRUCTIONS.md','integrations/chatgpt/SKILL_CATALOG.md','integrations/chatgpt/QUICK_START.md'):
    if not (ROOT/rel).is_file(): errors.append(f"Missing required file {rel}")
if not (ROOT/'integrations/chatgpt/references/EVIDENCE_AND_STOP.md').is_file(): errors.append("Missing ChatGPT evidence reference")
if errors:
    print("VALIDATION FAILED")
    print("\n".join(f"- {e}" for e in errors))
    sys.exit(1)
print(f"STRUCTURAL PASS: {len(found)} named skill directories, valid frontmatter/required sections, synchronized JSON manifests, required integration files present.")
print("LIMIT: This does not verify domain correctness, host discovery, platform integration, or measured token efficiency.")
