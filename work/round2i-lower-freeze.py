"""Freeze 256-row reports for two low-order schedules bounded by old component caps."""
from pathlib import Path
import hashlib
import importlib.util
import json
from fractions import Fraction as F
from itertools import groupby

spec=importlib.util.spec_from_file_location("budget",Path(__file__).with_name("round2i-lower-budget.py"))
budget=importlib.util.module_from_spec(spec)
spec.loader.exec_module(budget)
manifest={}
for v,kind,selected in [(0,"center",F("1.01")),(1,"variation",F("1.2"))]:
    base=(32,18 if v else 22)
    oracle=budget.W/f"round2g-validated-{kind}-416-672-32x{base[1]}.txt"
    baseline=oracle.read_bytes().splitlines()
    assert [int(x.split()[0]) for x in baseline]==list(range(416,672))
    candidates={}
    raw={}
    frozen_configs=({(16,8),(8,14),(8,10),(8,12)} if v else {(8,18),(8,14),(8,16),(16,14)})
    for f in sorted(budget.R.glob(f"{'v' if v else 'c'}-*x*.json")):
        conf=tuple(map(int,f.stem[2:].split("x")))
        if conf not in frozen_configs:continue
        candidates[conf]=budget.generate(v,*conf)
        raw[conf]=f.with_suffix(".txt").read_bytes().splitlines()
    for bound in (F("1"),F("1.001"),F("1.01"),F("1.1"),F("1.2"),F("2"),F("5"),F("10")):
        plan=[];big=(F(0),0,0)
        lines=list(baseline)
        for i in range(464,671):
            caps=[budget.prev(v,i,k) for k in range(4)]
            eligible=[c for c,rows in candidates.items() if i in rows and
                all(a<=bound*b for a,b in zip(rows[i],caps))]
            win=min([base]+eligible,key=lambda c:(c[0]*c[1]*(c[1]+1),c[0]*(c[1]+1),c))
            plan.append(win)
            new=caps if win==base else candidates[win][i]
            for k,(u,w) in enumerate(zip(new,caps)):
                assert w>0
                big=max(big,(F(u,w),i,k))
            if win!=base:lines[i-416]=raw[win][i-464]
        pieces=[(g[0][0],g[-1][0]+1,list(c)) for c,group in groupby(enumerate(plan,464),key=lambda ic:ic[1]) if (g:=list(group))]
        total=sum(n*(p+1) for n,p in plan)
        work=sum(n*p*(p+1) for n,p in plan)
        print(kind,str(bound),len(pieces),total,work,float(big[0]),big[1:],flush=True)
        if bound==selected:
            result=budget.R/f"selected-{kind}.txt"
            result.write_bytes(b"\n".join(lines)+b"\n")
            manifest[kind]=dict(multiplier=str(bound),worst=str(big[0]),worst_arc=big[1],
                worst_component=big[2],series_coefficients=total,work_proxy=work,
                substeps=sum(c[0] for c in plan),pieces=pieces,sha256=hashlib.sha256(result.read_bytes()).hexdigest(),
                original_sha256=hashlib.sha256(oracle.read_bytes()).hexdigest(),
                input_reports={f"{n}x{p}":hashlib.sha256((budget.R/f"{'v' if v else 'c'}-{n}x{p}.txt").read_bytes()).hexdigest()
                    for n,p in set(plan) if (n,p)!=base})
(budget.R/"selected.json").write_text(json.dumps(manifest,indent=2),encoding="ascii")
