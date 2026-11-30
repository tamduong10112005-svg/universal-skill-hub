from pathlib import Path
import json, re
ROOT=Path(__file__).resolve().parents[1]
cases=json.loads((ROOT/'tests/routing-tests/cases.json').read_text(encoding='utf-8'))
terms={
"flutter-developer":["flutter","dart"],"mobile-release-engineer":["release","android","ios","aab","ipa"],"python-developer":["python","ocr"],"database-engineer":["database","schema","postgres","sql"],"api-developer":["api","oauth","rest"],"code-reviewer":["review","diff","auth"],"plc-automation-engineer":["plc","ladder"],"electrical-power-engineer":["electrical","cable","short circuit","load calculation"],"power-protection-engineer":["relay","protection","coordination"],"autocad-assistant":["autocad","dwg","layer"],"bms-pccc-engineer":["bms","fire alarm","cause effect","ahu"],"embedded-iot-engineer":["esp32","mqtt","sensor"],"scada-engineer":["scada","historian"],"project-manager":["project","wbs","risk register"],"technical-writer":["sop","maintenance"],"research-assistant":["research methodology"],"business-strategist":["market entry","strategy"],"financial-analyst":["financial statements","financial analysis"],"tax-compliance-vn":["vat","vietnam tax"],"financial-modeler":["financial model","three-statement"],"engineering-orchestrator":["multi-discipline","engineering routing"],"business-finance-orchestrator":["business-finance","financial routing","startup runway","fundraising"]}
fail=[]
for c in cases:
    q=c['request'].lower(); candidates=[s for s,words in terms.items() if any(w in q for w in words)]
    if c['expected_skill'] not in candidates: fail.append((c['request'],c['expected_skill'],candidates))
print(f"Keyword routing coverage: {len(cases)-len(fail)}/{len(cases)} cases identify expected skill.")
print("LIMIT: keyword sanity check only; it does not evaluate model routing accuracy or token consumption.")
if fail:
    for item in fail: print("FAIL:",item)
    raise SystemExit(1)
