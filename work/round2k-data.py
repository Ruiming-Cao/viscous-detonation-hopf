"""Generate the 468..474 batch with the same exact arithmetic used for 464..467."""
import json,runpy
from pathlib import Path
work=Path(__file__).resolve().parent
gen=runpy.run_path(str(work/"round2j-data.py"))["gen"]
report={kind:gen(kind,468,7,"round2k",p) for kind,p in (("center",16),("variation",12))}
(work/"round2k-data.json").write_text(json.dumps(report,indent=2))
print(json.dumps(report))
