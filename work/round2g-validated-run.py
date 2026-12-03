"""Run validated local inclusions, then apply frozen dyadic weights exactly."""
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from struct import iter_unpack
import argparse
import ctypes
import json
import shutil
import subprocess

WORK=Path(__file__).resolve().parent
BIN=WORK/"round2g-validated-runtime"
EXE=BIN/"round2g-validated-flow.exe"
SOURCE=WORK/"round2g-validated-flow.cpp"
PKG=Path("C:/Users/Charming/anaconda3/pkgs")
MINGW=Path("D:/Programs/mingw64/bin")
LIB=Path("C:/Users/Charming/anaconda3/Library/bin")
files=[WORK/"round2f-centers.f64le",WORK/"round2f-blocks.f64le",WORK/"round2d-radii.f64le",WORK/"round2d-A.f64le"]
pins=["603a6e7bace502c2ca03f4a6b3ff6a9343212f3a53c3f9faa38065a0e38bb47a","6349b4ac5a5ee1740e0fd931f447f900956d1c876f5b6e6c70dac4f6f519fdff",
      "2f52d6b73e3021d7452b3889ca4ab8604f432d9bb21908809046f7303d1bafbf","c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad"]


def build():
    BIN.mkdir(exist_ok=True)
    for dll in [LIB/"libmpfr-6.dll",LIB/"libgmp-10.dll",MINGW/"libstdc++-6.dll",MINGW/"libgcc_s_seh-1.dll",MINGW/"libwinpthread-1.dll"]:
        shutil.copy2(dll,BIN/dll.name)
    subprocess.run([MINGW/"g++.exe","-O3","-std=c++17","-I",PKG/"mpfr-4.2.2-h883a981_0/Library/include",
                    "-I",PKG/"gmp-6.3.0-hfeafd45_2/Library/include",SOURCE,LIB/"libmpfr-6.dll","-o",EXE],check=True)
    (BIN/"source.sha256").write_text(sha256(SOURCE.read_bytes()).hexdigest(),encoding="ascii")


def ticks(w):
    e=(w>>52)&2047
    assert e!=2047
    n=w%(1<<52) if e==0 else ((1<<52)+w%(1<<52))<<(e-1)
    return -n if w>>63 else n


def maximum(values):
    value,q=max((v,j) for j,v in enumerate(values))
    ceil=-((-value.numerator*10**18)//value.denominator)
    return dict(row=q,upper=f"{ceil//10**18}.{ceil%10**18:018d}",exact=str(value))


def summarize(lines,begin,end,kind):
    vals=[]; deviations=[]; full=kind=="variation"
    for n,line in enumerate(lines,begin):
        a=line.split();assert int(a[0])==n and len(a)==(37 if full else 13),a
        items=[]
        for j in range(16 if full else 4):
            lo,hi=map(F,a[1+2*j:3+2*j]);assert lo<=hi
            items.append((int((lo.numerator<<210)//lo.denominator),int(-((-(hi.numerator<<210))//hi.denominator))))
        vals.append(items)
        if not full:
            b=F(a[-4])
            deviations.append(dict(arc=n,bound_below_micro=int(b*10**6),substep=int(a[-2]),component=int(a[-1])))
    r=[ticks(v) for v, in iter_unpack("<Q",files[2].read_bytes())]; assert min(r)>0
    bounds=[]; conservative=[]
    with files[3].open("rb") as f:
        for q in range(2708):
            raw=f.read(8*2708); lo=hi=indep=0
            for ix,words in enumerate(iter_unpack("<4Q",raw[(2+4*begin)*8:(2+4*end)*8])):
                v=list(map(ticks,words))
                if full:
                    for j in range(4):
                        c0=c1=0
                        for k,a in enumerate(v):
                            l,h=vals[ix][4*k+j]; aa,bb=a*l,a*h
                            c0+=min(aa,bb);c1+=max(aa,bb)
                            indep+=max(abs(aa),abs(bb))*r[begin+ix]
                        hi+=max(abs(c0),abs(c1))*r[begin+ix]
                else:
                    for a,(l,h) in zip(v,vals[ix]):
                        aa,bb=a*l,a*h;lo+=min(aa,bb);hi+=max(aa,bb);indep+=max(abs(aa),abs(bb))
            den=(r[q//4]<<(1284 if full else 210))
            bounds.append(F(max(abs(lo),abs(hi)),den));conservative.append(F(indep,den))
    summary=dict(weighted_interval_bound=maximum(bounds),independent_absolute_bound=maximum(conservative))
    if not full:
        summary["last_arcs_chord_lower"]=deviations[-8:]
        summary["arcs_certified_above_001"]=[d["arc"] for d in deviations if d["bound_below_micro"]>10000]
    return summary


def main():
    p=argparse.ArgumentParser();p.add_argument("kind",choices=["center","variation"])
    p.add_argument("--steps",type=int,default=32);p.add_argument("--order",type=int,default=22)
    p.add_argument("--begin",type=int,default=416);p.add_argument("--end",type=int,default=672)
    p.add_argument("--jobs",type=int,default=8);p.add_argument("--build",action="store_true")
    a=p.parse_args()
    exe_source_hash=sha256(SOURCE.read_bytes()).hexdigest()
    stamp=BIN/"source.sha256"
    if a.build or not EXE.exists() or not stamp.exists() or stamp.read_text()!=exe_source_hash:build()
    ctypes.windll.kernel32.SetErrorMode(3)
    for f,h in zip(files,pins):assert sha256(f.read_bytes()).hexdigest()==h
    def compute(start):
        args=[EXE,*files[:3],str(start),str(min(start+4,a.end)),str(a.steps),str(a.order),"4" if a.kind=="variation" else "0"]
        t=subprocess.run(args,text=True,capture_output=True)
        if t.returncode:raise RuntimeError(t.stderr or str(t.returncode))
        return t.stdout.splitlines(),t.stderr.splitlines()
    with ThreadPoolExecutor(max_workers=a.jobs) as pool:
        batches=list(pool.map(compute,range(a.begin,a.end,4)))
    lines=[row for batch,_ in batches for row in batch]
    dom=[row for _,batch in batches for row in batch]
    assert len(lines)==a.end-a.begin
    stem=WORK/f"round2g-validated-{a.kind}-{a.begin}-{a.end}-{a.steps}x{a.order}"
    stem.with_suffix(".txt").write_text("\n".join(lines)+"\n",encoding="ascii")
    assert len(dom)==len(lines)
    lows=[]
    for ix,line in enumerate(dom,a.begin):
        n,v,t=line.split();assert int(n)==ix and F(v)>0 and F(t)>0
        lows.append((F(v),F(t)))
    Path(str(stem)+".domain.txt").write_text("\n".join(dom)+"\n",encoding="ascii")
    info=summarize(lines,a.begin,a.end,a.kind)
    info.update(precision_bits=144,scope=[a.begin,a.end-1],steps=a.steps,order=a.order,
                source_sha256=exe_source_hash,data_sha256=dict(zip([f.name for f in files],pins)),
                volume_lower=str(min(v for v,t in lows)),gap_lower=str(min(t for v,t in lows)))
    stem.with_suffix(".json").write_text(json.dumps(info,indent=2)+"\n",encoding="utf-8")
    print(a.kind,info["weighted_interval_bound"]["upper"],info["independent_absolute_bound"]["upper"],flush=True)

if __name__=="__main__":main()
