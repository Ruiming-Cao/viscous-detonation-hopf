"""Build project modules from source under the pinned Lake environment (Python 3.10+)."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
PKG = ROOT / "outputs/HopfSpec"
AUDIT = ROOT / "work/round2ac-kernel/Audit.lean"
CACHE = ROOT / ".proof-build"
IMPORT = re.compile(r"^import[ \t]+([\w.]+(?:[ \t]+[\w.]+)*)[ \t]*(?:--[^\n]*)?$", re.M)
BIN = re.compile(r'(?:packed_f64_rows|lite_pack)\s+"([\w./-]+)"')


def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def imports(s):
    return [m for line in IMPORT.findall(s) for m in line.split()]


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("--plan", action="store_true", help="check import graph and packed data without Lean")
    args.add_argument("modules", nargs="*", help="default: all modules in the 2ac axiom audit")
    opts = args.parse_args()
    index = {}
    for top in (ROOT / "outputs", ROOT / "work"):
        for folder, dirs, files in os.walk(top):
            dirs[:] = [d for d in dirs if not d.startswith(".")]
            for f in files:
                if f.endswith(".lean"):
                    p = Path(folder)/f
                    name = ".".join(p.relative_to(PKG).with_suffix("").parts) if p.is_relative_to(PKG) else p.stem
                    index.setdefault(name, []).append(p)
    wanted = opts.modules or imports(AUDIT.read_text(encoding="utf-8-sig"))
    order = {}
    visiting = set()

    def visit(m):
        if m in order:
            return
        if m in visiting:
            raise ValueError("import cycle at "+m)
        visiting.add(m)
        paths = index.get(m)
        if not paths:
            raise ValueError("missing project module "+m)
        p = paths[0]
        if len(paths)>1 and len({digest(q) for q in paths}) != 1:
            raise ValueError("ambiguous project module "+m)
        s = p.read_text(encoding="utf-8-sig")
        deps = []
        for d in imports(s):
            if d.split(".")[0] in {"Mathlib","Lean","Init","Std","Batteries","Aesop","Qq","ProofWidgets"}:
                continue
            visit(d)
            deps.append(d)
        data = [p.parent/n for n in BIN.findall(s)]
        for q in data:
            if not q.is_file():
                raise FileNotFoundError(q)
        visiting.remove(m)
        order[m] = p,deps,data

    for m in wanted:
        visit(m)
    print(f"{len(order)} project modules; imports and packed inputs located.", flush=True)
    if opts.plan:
        return
    version = subprocess.check_output(["lean","--version"],text=True)
    if "version 4.19.0," not in version:
        raise ValueError("Use Lean 4.19.0 under the pinned Lake environment")
    CACHE.mkdir(exist_ok=True)
    env = os.environ.copy()
    env["LEAN_PATH"] = os.pathsep.join([str(CACHE),env.get("LEAN_PATH","")])
    lock = digest(PKG/"lake-manifest.json")
    keys, blobs = {},{}
    for i,(m,(p,deps,data)) in enumerate(order.items(),1):
        bits = [version,lock,digest(p),*(keys[d] for d in deps)]
        for q in data:
            if q not in blobs:
                blobs[q] = digest(q)
            bits.append(blobs[q])
        key = hashlib.sha256("\n".join(bits).encode()).hexdigest()
        keys[m] = key
        mod = Path(*m.split("."))
        obj = CACHE/mod.with_suffix(".olean")
        stamp = obj.with_suffix(".json")
        if obj.exists() and stamp.exists() and json.loads(stamp.read_text()) == [key,digest(obj)]:
            continue
        obj.parent.mkdir(parents=True,exist_ok=True)
        stamp.unlink(missing_ok=True)
        print(f"[{i}/{len(order)}] {m}",flush=True)
        srcroot = PKG if p.is_relative_to(PKG) else p.parent
        subprocess.run(["lean","-j","1","--root="+str(srcroot),"-o",str(obj),str(p)],env=env,check=True)
        stamp.write_text(json.dumps([key,digest(obj)]))
    if not opts.modules:
        output = subprocess.check_output(["lean","-j","1","--root="+str(AUDIT.parent),str(AUDIT)],env=env,encoding="utf8")
        expected = re.findall(r"^#print axioms (\S+)",AUDIT.read_text(encoding="utf8"),re.M)
        if len(expected)!=30:
            raise ValueError("Unexpected 2ac audit declaration list")
        for d in expected:
            match = re.search(r"^'"+re.escape(d)+r"' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)\s*$",output,re.M)
            if not match or (match[1] and not {x.strip() for x in match[1].split(",")} <= {"propext","Classical.choice","Quot.sound"}):
                raise ValueError("Axiom audit failed for "+d)
        print(output)
        print("PASS: 30 audited declarations")


if __name__ == "__main__":
    main()
