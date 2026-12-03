"""Lean kernel replay for the hot quarter and its 16 polynomial panels."""
import hashlib
import json
import os
import re
import runpy
import subprocess
import sys
from pathlib import Path

w=Path(__file__).resolve().parent
out=w.parent/"outputs"
build=w/"round2t-kernel"
build.mkdir(exist_ok=True)
old=runpy.run_path(str(w/"check-round2s.py"))
base,digest=old["base"],old["digest"]
parent=w/"round2s-kernel/audit.log"
if digest(parent)!="c5bc59cc07a5661a349faa00b23d0e064bea9278b2a81b7615bd63d6d911b6b5":
    raise RuntimeError("Parent proof audit changed")
env=old["env"].copy()
env["LEAN_PATH"]=os.pathsep.join([str(build),env["LEAN_PATH"]])
roots=[w/("round2t-"+n) for n in ("poly","theory","build","red")]+[out]

def source(name):
    return next(p/(name+".lean") for p in roots if (p/(name+".lean")).exists())

def run(name):
    src=source(name)
    deps=re.findall(r"^import (Round2t\w+)\s*$",src.read_text(encoding="utf8"),re.M)
    key=hashlib.sha256((digest(parent)+digest(src)+
            "".join(digest(build/(d+".olean")) for d in deps)).encode()).hexdigest()
    artifact,log=build/(name+".olean"),build/(name+".log")
    if artifact.exists() and log.exists() and log.read_text(encoding="utf8").startswith(
            f"key={key} olean={digest(artifact)} exit=0\n"):
        return
    result=subprocess.run([base["LEAN"],"-j","1","--root="+str(src.parent),"-o",artifact,src],
                          cwd=src.parent,env=env,capture_output=True,encoding="utf8")
    msg=result.stdout+result.stderr
    if result.returncode:
        log.write_text(msg,encoding="utf8")
        raise RuntimeError(msg)
    base["validate"](msg)
    log.write_text(f"key={key} olean={digest(artifact)} exit=0\n"+msg,encoding="utf8")
    print(name,"verified",flush=True)

def audit():
    """Re-import the end theorem and query every public theorem in its new modules."""
    lines = [f"Round2s audit sha256={digest(parent)}"]
    for module, src_hash, olean_hash in re.findall(
            r"^(\w+) source=(\w+) olean=(\w+)$", parent.read_text(encoding="utf8"), re.M):
        if digest(old["source"](module)) != src_hash or digest(old["build"]/(module+".olean")) != olean_hash:
            raise ValueError("Changed parent module "+module)
    centers = w/"round2f-centers.f64le"
    if digest(centers) != "603a6e7bace502c2ca03f4a6b3ff6a9343212f3a53c3f9faa38065a0e38bb47a":
        raise ValueError("Changed centers")
    lines.append(f"{centers.name} sha256={digest(centers)}")
    modules, declarations = [], []
    def visit(name):
        if name in modules:
            return
        body = source(name).read_text(encoding="utf8")
        for dep in re.findall(r"^import (Round2t\w+)\s*$", body, re.M):
            visit(dep)
        run(name)
        modules.append(name)
        lines.append(f"{name} source={digest(source(name))} olean={digest(build/(name+'.olean'))}")
        namespace = ""
        for line in body.splitlines():
            if line.startswith("namespace "):
                namespace = line.split()[1]
            match = re.match(r"^theorem ([\w']+)", line)
            if match:
                declarations.append(namespace+"."+match[1])
    visit("Round2tPhysical")
    visit("Round2tIgnitionAnchor")
    if len(set(declarations)) != len(declarations):
        raise ValueError("Duplicate theorem in audit")
    query = build/"Audit.lean"
    query.write_text("".join(f"import {n}\n" for n in modules) +
                     "".join(f"#print axioms {d}\n" for d in declarations), encoding="utf8")
    result = subprocess.run([base["LEAN"],"-j","1","--root="+str(build),query],
                            cwd=build,env=env,capture_output=True,encoding="utf8")
    msg = result.stdout + result.stderr
    if result.returncode:
        raise RuntimeError(msg)
    base["validate"](msg)
    for name in declarations:
        match = re.search(rf"^'{re.escape(name)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)\s*$",msg,re.M)
        if not match or (match[1] and not set(match[1].split(", ")) <= old["tail"]["ALLOWED"]):
            raise ValueError("Missing or unexpected axioms for "+name)
    log = build/"audit.log"
    log.write_text("\n".join([*lines,msg]),encoding="utf8")
    print(f"{len(modules)} modules, {len(declarations)} declarations, sha256={digest(log)}")

def prefix():
    tail = old["tail"]
    cache, src = tail["BUILD"], tail["SRC"]
    snap = json.loads((cache/"progress.json").read_text(encoding="utf8"))
    frontier = snap["frontier"]
    for arc in range(507, frontier+1):
        name = f"TailArc{arc}Report"
        stamp = json.loads(tail["certificate"](name).read_text(encoding="utf8"))
        log = cache/(name+".log")
        for kind, file in [("source",src/(name+".lean")),("olean",cache/(name+".olean")),("log",log)]:
            if digest(file) != stamp[kind]:
                raise ValueError(f"Changed {file}")
        msg = log.read_text(encoding="utf8")
        if "exit=0" not in msg.splitlines()[0] or f"'HopfSpec.TailArc{arc}.physical' depends on axioms:" not in msg:
            raise ValueError(name)
        base["validate"](msg)
    print(f"verified 507..{frontier} ({frontier-506}/164), xi={(frontier+1)/4-168}, remaining={670-frontier}, pid={snap['pid']}")

if __name__=="__main__":
    if sys.argv[1:] == ["--prefix"]:
        prefix()
    elif sys.argv[1:] in ([],["--audit"]):
        audit()
    else:
        for module in sys.argv[1:]:
            run(module)
