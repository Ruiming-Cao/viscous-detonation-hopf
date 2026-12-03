"""Compile the 507..670 Taylor certificates with bounded concurrency and source/data-aware restart."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
import argparse
import ctypes
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import runpy
import subprocess
import time

WORK = Path(__file__).resolve().parent
ROOT = WORK.parent
SRC = WORK / "remaining-tail"
BUILD = WORK / "remaining-tail-kernel"
BASE = runpy.run_path(str(WORK / "check-round2i.py"))
PIN = "9c918ef399f2a654a83a8be86e9b3b356dbb5bec15ef53bc42275420e410a06a"
MANIFEST = "43b229bbaf1c1c77202c0f805db4f1757cbb33155288537f11775e7ed59a77a2"
PACKED = "b71fbadeda9070bdd84213e6463a3f3211f5d6f3ec46d32a9b3656017914d240"
IMPORT = re.compile(r"^import (\w+)\s*$", re.M)
BINARY = re.compile(r'packed_f64_rows\s+"([^"]+)"')
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}

def digest(path):
    return sha256(path.read_bytes()).hexdigest()

def atomic(path, data):
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(data, encoding="utf8")
    for attempt in range(12):
        try:
            os.replace(tmp, path)
            return
        except PermissionError:
            if attempt == 11:
                if path.name == "progress.json":
                    return  # A reader can hold this optional snapshot open on Windows.
                raise
            time.sleep(min(0.05 * 2**attempt, 1))

def certificate(name):
    return BUILD / (name+".audit.json")

def environment():
    previous = BASE["previous"]
    parents = [WORK / f"round{r}-kernel" for r in ("2o","2n","2m","2l","2k","2j","2i","2h")]
    libs = [previous["OLD"], *[WORK/k for k in ("round2f-kernel-p2t3n512","round2e-gain-build",
            "round2d-kernel-vs3_mtoo","center-certificate-build","hopf-verified-wt6w3kpx","reuse-lib")]]
    libs += sorted((BASE["FORMAL"]/".lake/packages").glob("*/.lake/build/lib/lean"))
    return dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,[BUILD,*parents,*libs])))

def preflight():
    parent = WORK/"round2n-left-kernel.log"
    if digest(parent)!=PIN or digest(WORK/"round2k-replay/manifest.json")!=MANIFEST:
        raise ValueError("Archive or parent audit changed")
    if digest(SRC/"manifest.json")!=PACKED:
        raise ValueError("Packed Taylor manifest changed")
    packed=json.loads((SRC/"manifest.json").read_text(encoding="utf8"))
    if packed["input_sha256"]!=MANIFEST or set(map(int,packed["arcs"]))!=set(range(507,671)):
        raise ValueError("Missing or extra arc in the packed archive")
    for arc in packed["arcs"].values():
        for kind in ("center","variation"):
            for f in arc[kind]["files"].values():
                path=SRC/f["path"]
                if path.stat().st_size!=f["bytes"] or digest(path)!=f["sha256"]:
                    raise ValueError(f"Packed Taylor data changed: {path}")
    for name,h in re.findall(r"^(\w+\.lean) sha256=(\w+) exit=0$",parent.read_text(encoding="utf8"),re.M):
        if digest(ROOT/"outputs"/name)!=h or not (WORK/"round2n-kernel"/Path(name).with_suffix(".olean")).exists():
            raise ValueError(f"Parent proof disagrees with audit: {name}")
    asm=ROOT/"outputs/Round2oAssembly.lean"
    record=(WORK/"round2o-kernel/Round2oAssembly.log").read_text(encoding="utf8")
    if not record.startswith(f"{asm.name} sha256={digest(asm)} exit=0"):
        raise ValueError("Unverified common assembly")
    BASE["validate"](record)
    return PIN + MANIFEST + PACKED + digest(asm)

def free_memory():
    if os.name!="nt":
        return float("inf")
    buf=ctypes.create_string_buffer(64)
    ctypes.c_ulong.from_buffer(buf).value=64
    if not ctypes.windll.kernel32.GlobalMemoryStatusEx(ctypes.byref(buf)):
        raise OSError("Cannot measure available RAM")
    return ctypes.c_uint64.from_buffer(buf,16).value / 2**30

def graph(targets):
    info={}
    def read(name):
        if name in info:
            return
        source=SRC/(name+".lean")
        body=source.read_text(encoding="utf-8-sig")
        deps=[k for k in IMPORT.findall(body) if k.startswith("Tail")]
        info[name]=(source,deps)
        for dep in deps:
            read(dep)
    for name in targets:
        read(name)
    return info

def run_module(name,path,deps,salt,env):
    body=path.read_text(encoding="utf-8-sig")
    binaries={f:digest(SRC/f) for f in BINARY.findall(body)}
    source_hash=digest(path)
    stamp=sha256(json.dumps([salt,source_hash,deps,binaries],sort_keys=True).encode()).hexdigest()
    artifact=BUILD/(name+".olean"); log=BUILD/(name+".log"); cert=certificate(name)
    if artifact.exists() and cert.exists() and log.exists():
        old=json.loads(cert.read_text(encoding="utf8"))
        if old["key"]==stamp and old["olean"]==digest(artifact) and old["log"]==digest(log):
            return stamp
    temp=BUILD/(name+".partial.olean")
    start=time.monotonic()
    r=subprocess.run([BASE["LEAN"],"-j","1","--root="+str(SRC),"-o",str(temp),str(path)],cwd=SRC,
                     env=env,capture_output=True,encoding="utf8",errors="replace")
    msg=r.stdout+r.stderr
    atomic(log,f"{path.name} sha256={source_hash} exit={r.returncode}\n"+msg)
    if r.returncode:
        raise ValueError(f"{name} failed; {log}")
    BASE["validate"](msg)
    if re.fullmatch(r"TailArc\d+Report",name):
        fq="HopfSpec."+name.removesuffix("Report")+".physical"
        if f"'{fq}' depends on axioms:" not in msg:
            raise ValueError(f"Missing physical theorem audit: {name}")
    if name=="TailToZero":
        for key in ("next164","to_zero_center","to_zero_derivative","to_zero_secant"):
            if f"'HopfSpec.VerifiedTail.{key}' depends on axioms:" not in msg:
                raise ValueError(f"Missing end theorem: {key}")
    if digest(path)!=source_hash or any(digest(SRC/f)!=v for f,v in binaries.items()):
        raise ValueError(f"Input changed during compilation: {name}")
    # Windows may keep a validated import mapped in another Lean process.
    # An identical artifact already contains the exact newly checked proof.
    if artifact.is_file() and digest(temp)==digest(artifact):
        temp.unlink(missing_ok=True)
    else:
        for attempt in range(8):
            try:
                os.replace(temp,artifact)
                break
            except PermissionError:
                if attempt==7: raise
                time.sleep(1+attempt)
    atomic(cert,json.dumps(dict(key=stamp,source=source_hash,olean=digest(artifact),log=digest(log),
                                seconds=round(time.monotonic()-start,2),binaries=binaries),sort_keys=True))
    return stamp

def order(name):
    arc=re.search(r"(?:TailArc|TailBlock)(\d+)",name)
    return (int(arc[1]) if arc else (671 if name=="TailToZero" else 0),
            0 if name.endswith(("Report","Data","Checks")) else 1,name)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--through",type=int,default=670,choices=range(507,671),metavar="507..670")
    ap.add_argument("--jobs",type=int,default=7)
    ap.add_argument("--wait-inputs",action="store_true")
    args=ap.parse_args()
    if not 1<=args.jobs<=16: ap.error("jobs must be between 1 and 16")
    BUILD.mkdir(exist_ok=True)
    # Windows file lock is released on exit, including an interrupted run.
    import msvcrt
    lock=(BUILD/"dispatch.lock").open("a+b")
    lock.seek(0)
    msvcrt.locking(lock.fileno(),msvcrt.LK_NBLCK,1)
    env=environment(); salt=preflight()
    targets=[f"TailArc{i}Report" for i in range(507,args.through+1)]
    if args.through==670: targets.append("TailToZero")
    done={}; active={}; frontier=506; ready_arcs=set(); waiting=list(targets); info={}; pending=set()
    def status():
        atomic(BUILD/"progress.json", json.dumps(dict(pid=os.getpid(),through=args.through,frontier=frontier,
              reports=len(ready_arcs),modules=len(done),active=list(active.values()),time=time.time())))
    # Input generation may overlap checking. A target enters the queue only when its full import tree exists.
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while waiting or pending or active:
            while waiting:
                try: new=graph([waiting[0]])
                except FileNotFoundError:
                    if not args.wait_inputs: raise
                    break
                waiting.pop(0)
                pending.update(new.keys()-info.keys())
                info.update(new)
            for n in sorted(pending,key=order):
                if len(active)>=args.jobs: break
                if free_memory()<4.5 and active: break
                path,deps=info[n]
                if not all(k in done for k in deps): continue
                active[pool.submit(run_module,n,path,{k:done[k] for k in deps},salt,env)]=n
                pending.remove(n)
            status()
            if active:
                finished,_=wait(active,timeout=10,return_when=FIRST_COMPLETED)
                for future in finished:
                    n=active.pop(future); done[n]=future.result()
                    if re.fullmatch(r"TailArc\d+Report",n):
                        ready_arcs.add(int(n[7:-6]))
                        while frontier+1 in ready_arcs: frontier+=1
                        print(f"Kernel verified {n}; contiguous through arc {frontier}.",flush=True)
            elif waiting: time.sleep(5)
            elif pending: raise ValueError("Import cycle")
    status()
    print(f"Verified {len(ready_arcs)} arcs, {len(done)} modules. Last global arc {frontier}.",flush=True)

if __name__=="__main__":
    main()
