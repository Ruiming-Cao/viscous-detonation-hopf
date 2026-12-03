"""Check parameter regularity and continuation theorems against the pinned 2ab modules."""
from pathlib import Path
import hashlib
import os
import re
import runpy
import subprocess
import sys
import time

w = Path(__file__).resolve().parent
prev = runpy.run_path(str(w/"check-round2ab.py"))
digest, base = prev["digest"], prev["base"]
parent = prev["build"]/"audit.log"
if digest(parent) != "412e84dcddb31541b2b3b42c159182f591b3a6ae076c2445cf97d8ee661ae906":
    raise ValueError("The 2ab audit changed")
build = w/"round2ac-kernel"
build.mkdir(exist_ok=True)
roots = [w/("round2ac-"+s) for s in ("cert","build","theory","red","rows")]+[w.parent/"outputs"]
env = prev["env"].copy()
env["LEAN_PATH"] = os.pathsep.join([str(build),str(prev["build"]),env["LEAN_PATH"]])

def source(name):
    return next(p/(name+".lean") for p in roots if (p/(name+".lean")).is_file())

def run(name, checked=None):
    if checked is None:
        checked=set()
    if name in checked:
        return
    src = source(name)
    body = src.read_text(encoding="utf-8-sig")
    deps = re.findall(r"^import (Round2ac\w+)\s*$",body,re.M)
    for dep in deps:
        run(dep,checked)
    binaries = [src.parent/path for path in re.findall(r'(?:packed_f64_rows|lite_pack)\s+"([^"\s]+)"',body)]
    def fingerprint():
        return hashlib.sha256("".join([digest(parent),digest(src),*(digest(b) for b in binaries),
            *(digest(build/(d+".olean")) for d in deps)]).encode()).hexdigest()
    key = fingerprint()
    obj, log = build/(name+".olean"),build/(name+".log")
    if obj.exists() and log.exists() and log.read_text(encoding="utf8").startswith(
            f"key={key} olean={digest(obj)} exit=0\n"):
        checked.add(name)
        return
    start = time.monotonic()
    proc = subprocess.run([base["LEAN"],"-j","1","--root="+str(src.parent),"-o",obj,src],
                          cwd=src.parent,env=env,capture_output=True,encoding="utf8")
    msg = proc.stdout+proc.stderr
    if proc.returncode:
        log.write_text(msg,encoding="utf8")
        raise RuntimeError(msg)
    base["validate"](msg)
    if key!=fingerprint():
        raise ValueError("Proof inputs changed while checking "+name)
    log.write_text(f"key={key} olean={digest(obj)} exit=0\n"+msg,encoding="utf8")
    checked.add(name)
    print(name,"verified",round(time.monotonic()-start,2),flush=True)

def audit(targets):
    modules, declarations = [], []
    checked=set()
    manifest = [f"2ab audit={digest(parent)}"]
    for name, srch, objh in re.findall(r"^(\w+) source=(\w+) olean=(\w+)$",parent.read_text(encoding="utf8"),re.M):
        if digest(prev["source"](name)) != srch or digest(prev["build"]/(name+".olean")) != objh:
            raise ValueError("Parent module changed: "+name)
    def visit(name):
        if name in modules:
            return
        src = source(name)
        body = src.read_text(encoding="utf-8-sig")
        for dep in re.findall(r"^import (Round2ac\w+)\s*$",body,re.M):
            visit(dep)
        run(name,checked)
        modules.append(name)
        manifest.append(f"{name} source={digest(src)} olean={digest(build/(name+'.olean'))}")
        for path in re.findall(r'(?:packed_f64_rows|lite_pack)\s+"([^"\s]+)"',body):
            manifest.append(f"{path} sha256={digest(src.parent/path)}")
        scopes = []
        for line in body.splitlines():
            if line.startswith("namespace "):
                scopes.append(line.split()[1])
            elif scopes and line == "end "+scopes[-1]:
                scopes.pop()
            match = re.match(r"^theorem ([\w']+)",line)
            if match:
                declarations.append(".".join([*scopes,match[1]]))
    for name in targets:
        visit(name)
    query = build/"Audit.lean"
    query.write_text("".join("import "+m+"\n" for m in modules) +
                     "".join("#print axioms "+d+"\n" for d in declarations),encoding="utf8")
    proc = subprocess.run([base["LEAN"],"-j","1","--root="+str(build),query],cwd=build,
                          env=env,capture_output=True,encoding="utf8")
    msg = proc.stdout+proc.stderr
    if proc.returncode:
        raise RuntimeError(msg)
    base["validate"](msg)
    for d in declarations:
        match = re.search(rf"^'{re.escape(d)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)\s*$",msg,re.M)
        if not match or (match[1] and not {item.strip() for item in match[1].split(",")} <= {"propext","Classical.choice","Quot.sound"}):
            raise ValueError("Unaudited: "+d)
    log = build/"audit.log"
    log.write_text("\n".join([*manifest,msg]),encoding="utf8")
    print(len(modules),"modules,",len(declarations),"declarations, sha256="+digest(log))

if __name__ == "__main__":
    if sys.argv[1:2] == ["--audit"]:
        audit(["Round2acPhysical","Round2acQuarterVariation",*sys.argv[2:]])
    else:
        for module in sys.argv[1:]:
            run(module)










