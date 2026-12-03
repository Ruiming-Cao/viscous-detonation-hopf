"""Choose a smaller schedule; round2i-lower-budget rechecks it with integer arithmetic."""
import importlib.util
import json
import os
from pathlib import Path

os.environ["OPENBLAS_NUM_THREADS"]="1"
import numpy as np

spec=importlib.util.spec_from_file_location("budgets",Path(__file__).with_name("round2i-lower-budget.py"))
budgets=importlib.util.module_from_spec(spec)
spec.loader.exec_module(budgets)
W=budgets.W
weights=np.repeat(np.array([float(x) for x in budgets.weights]),4)
amat=np.memmap(W/"round2d-A.f64le",mode="r",dtype="<f8",shape=(2708,2708))
blocks=np.abs(amat[:,2+4*464:2+4*672])/weights[:,None]
for v,kind,limit in ((0,"center",0.000796),(1,"variation",0.000094)):
    old=np.array([[budgets.prev(v,i,k)/budgets.scale for k in range(4)] for i in range(464,672)])
    archive=(32,18 if v else 22)
    accounts=blocks@old.ravel()
    runs={}
    for f in sorted(budgets.R.glob(f"{'v' if v else 'c'}-*x*.json")):
        n,p=map(int,f.stem[2:].split("x"))
        runs[n,p]=budgets.generate(v,n,p)
    plans={}
    for i in range(464,671):
        a=blocks[:,4*(i-464):4*(i-463)]
        options=sorted(runs,key=lambda c:(c[0]*c[1]*(c[1]+1),c[0]*(c[1]+1),c))
        for c in options:
            if i not in runs[c]:continue
            error=np.array([x/budgets.scale for x in runs[c][i]])
            change=a@(error-old[i-464])
            if (accounts+change).max()<=limit:
                plans[i]=c
                accounts+=change
                break
    (budgets.R/(kind+"-choices.json")).write_text(json.dumps(plans))
    from collections import Counter
    allc=[plans.get(i,archive) for i in range(464,671)]
    print(kind,dict(Counter(allc)),round(float(accounts.max()),14),int(accounts.argmax()),
          sum(n*(p+1) for n,p in allc),sum(n*p*(p+1) for n,p in allc),flush=True)
