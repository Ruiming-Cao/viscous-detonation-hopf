import json
from pathlib import Path
from urllib.parse import urlencode
from urllib.request import Request, urlopen

def read(path, params):
    url = "https://api.openalex.org/works" + path + "?" + urlencode(params)
    req = Request(url, headers={"User-Agent": "Bibliographic-lookup/1.0"})
    with urlopen(req, timeout=12) as reply:
        return json.load(reply)

seeds = ["10.1007/s00220-010-1175-8", "10.1137/140980223", "10.1007/s00205-009-0269-0"]
# Search separately by title for the Beck paper to avoid assuming its journal ID.
beck = read("", {"filter":"title.search:nonlinear stability of time-periodic viscous shocks","select":"id,title,doi","per_page":5})
seeds = seeds[:2] + [i["doi"] for i in beck["results"] if i["title"].lower().replace("‐","-") == "nonlinear stability of time-periodic viscous shocks" and i["doi"]]
report = []
for doi in seeds:
    work = read("", {"filter":"doi:"+doi, "select":"id,title,doi", "per_page":2})["results"][0]
    cursor = "*"
    citing = []
    while cursor:
        page = read("", {"filter":"cites:"+work["id"].split("/")[-1], "per_page":100, "cursor":cursor, "select":"id,title,doi,publication_year"})
        citing.extend(page["results"])
        cursor = page["meta"].get("next_cursor")
        if not page["results"]:
            break
    report.append({"seed":work, "citing":citing})
    print(work["title"], len(citing), flush=True)
Path(__file__).with_name("citing_works.json").write_text(json.dumps(report,ensure_ascii=False,indent=1),encoding="utf-8")
