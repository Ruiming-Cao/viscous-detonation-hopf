"""Rebuild the real bounds and the independent obstruction to extension to zero."""
from concurrent.futures import ThreadPoolExecutor
import importlib.util
import os
from pathlib import Path

source=Path(__file__).with_name("check-round2g-budget.py")
spec=importlib.util.spec_from_file_location("budget_check",source)
check=importlib.util.module_from_spec(spec)
spec.loader.exec_module(check)
libs=[check.BUILD,check.WORK/"round2f-budget-build",check.CACHE,check.WORK/"hopf-verified-wt6w3kpx",
      check.WORK/"reuse-lib",*sorted((check.FORMAL/".lake/packages").glob("*/.lake/build/lib/lean"))]
env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,libs)))
logs=[check.compile_module(name,env) for name in ("QuadraticBudgetSound","QuadraticBudgetCenters")]
with ThreadPoolExecutor(max_workers=2) as pool:
    logs.extend(pool.map(lambda n:check.compile_module(n,env),["QuadraticBudgetResult","QuadraticBudgetToZero"]))
(check.WORK/"round2g-budget-assembly.log").write_text("".join(logs),encoding="utf-8")
