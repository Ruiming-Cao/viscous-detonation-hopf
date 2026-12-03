"""Explore low-order physical enclosures on 464..670, with exact weighted 2708-row budgets."""
import argparse,ctypes,hashlib,json,os,struct,subprocess,time
from fractions import Fraction as F
from pathlib import Path
W=Path(__file__).resolve().parent
R=W/"round2i-lower-budget";R.mkdir(exist_ok=True)
runtime=W/"round2g-validated-runtime"
exe=runtime/"round2g-validated-flow.exe"
scale=1<<210
weights=[F(v) for v, in struct.iter_unpack("<d",(W/"round2d-radii.f64le").read_bytes())]
old=(W/"round2g-direct-caps.bin").read_bytes()
assert hashlib.sha256(old).hexdigest()=="024e42de424210485f2b92c62a6474da1268576ae6b2e26ff860892a40ddd2cd"
def prev(v,i,k):
    offset=32*(v*1024+4*(i-416)+k)
    return int.from_bytes(old[offset:offset+32],"little")
def generate(v,n,p):
    name=f"{'v' if v else 'c'}-{n}x{p}"
    status=R/(name+".json")
    if not status.exists():
        start=time.monotonic()
        args=[exe,W/"round2f-centers.f64le",W/"round2f-blocks.f64le",W/"round2d-radii.f64le",
              "464","671",str(n),str(p),"4" if v else "0"]
        out=subprocess.run(args,capture_output=True)
        lines=out.stdout.splitlines()
        (R/(name+".txt")).write_bytes(b"\n".join(lines)+b"\n")
        (R/(name+".domain")).write_bytes(out.stderr)
        stat=dict(start=464,stop=464+len(lines),seconds=time.monotonic()-start,status=out.returncode)
        if out.returncode:
            stat["reason"]=out.stderr.decode("ascii").splitlines()[-1]
        status.write_text(json.dumps(stat),encoding="ascii")
        print(name,stat,flush=True)
    arr={}
    for ix,row in enumerate((R/(name+".txt")).read_bytes().splitlines(),464):
        a=row.decode("ascii").split()
        assert int(a[0])==ix and len(a)==(37 if v else 13)
        z=[max(abs(F(a[1+2*k])),abs(F(a[2+2*k]))) for k in range(16 if v else 4)]
        if v:z=[sum(z[4*k:4*k+4])*weights[ix] for k in range(4)]
        arr[ix]=[int((e*scale).__ceil__()) for e in z]
    return arr
def matrix_word(w):
    w &= (1<<63)-1
    exp=w>>52;m=w%2**52
    return ((2**52+m)<<(exp-1)) if exp else m
def main():
    parser=argparse.ArgumentParser();parser.add_argument("configs",nargs="+");parser.add_argument("--budget",action="store_true")
    args=parser.parse_args()
    ctypes.windll.kernel32.SetErrorMode(3)
    assert (runtime/"source.sha256").read_text().strip()==hashlib.sha256((W/"round2g-validated-flow.cpp").read_bytes()).hexdigest()
    configs=[tuple(map(int,c.split("x"))) for c in args.configs]
    allruns=[{conf:generate(v,*conf) for conf in configs} for v in range(2)]
    if not args.budget:return
    rows=2708
    out={}
    for v,runs in enumerate(allruns):
        def orig(i):return [prev(v,i,k) for k in range(4)]
        baseline=(32,18 if v else 22)
        plans=[("original",{})]
        plans.extend((f"{n}x{p}",{i:(n,p) for i in run}) for (n,p),run in runs.items() if len(run)==207)
        for multiplier in (1,2,5,10,50,100,1000):
            choices={}
            for i in range(464,671):
                av=[(n*p*(p+1),n,p) for (n,p),run in runs.items() if i in run and
                    all(a<=multiplier*b for a,b in zip(run[i],orig(i)))]
                if av:
                    _,n,p=min(av);choices[i]=(n,p)
            plans.append((f"local-factor-{multiplier}",choices))
        greedy_path=R/("variation-choices.json" if v else "center-choices.json")
        if greedy_path.exists():
            selections=json.loads(greedy_path.read_text())
            choices={int(i):tuple(c) for i,c in selections.items()}
            if all(c in runs and i in runs[c] for i,c in choices.items()):
                plans.append(("direct-mixed",choices))
        arrays=[];meta=[]
        for name,choices in plans:
            caps=[];worst=(F(0),0,0);pieces=[];total=work=nt=0
            for i in range(464,672):
                conf=choices.get(i,baseline)
                r=runs[conf][i] if i in choices else orig(i)
                if i<671:
                    if not pieces or pieces[-1][2]!=list(conf):pieces.append([i,i+1,list(conf)])
                    else:pieces[-1][1]=i+1
                    n,p=conf;total+=n*(p+1);work+=n*p*(p+1);nt+=n
                    worst=max(worst,*[(F(c,base),i,k) for k,(c,base) in enumerate(zip(r,orig(i))) if base])
                caps+=r
            arrays.append(caps)
            meta.append(dict(name=name,substeps=nt,coefficients=total,convolutions_proxy=work,
                worst_cap_ratio=float(worst[0]),worst_arc=worst[1],worst_k=worst[2],pieces=pieces))
        # Use the previous exact cap at 671 in every run. Previous quarters
        # 416..463 are already charged in the proven prefix budget.
        maxima=[(F(0),0) for _ in plans]
        h=hashlib.sha256()
        with (W/"round2d-A.f64le").open("rb") as stream:
            for q in range(rows):
                row=stream.read(8*rows);h.update(row)
                a=[matrix_word(x) for x, in struct.iter_unpack("<Q",row[8*(2+4*464):8*(2+4*672)])]
                # Remove a common dyadic factor to keep dot products small.
                shift=min((x&-x).bit_length()-1 for x in a if x) if any(a) else 0
                a=[x>>shift for x in a]; w=weights[q//4]
                for j,caps in enumerate(arrays):
                    val=F(sum(x*y for x,y in zip(a,caps)),(1<<(1074-shift))*scale)/w
                    maxima[j]=max(maxima[j],(val,q))
        assert h.hexdigest()=="c48788817adad63fac4e6f1ab71f43b1415eb750318f7ddc792582ffcf6aa0ad"
        for d,(val,q) in zip(meta,maxima):
            d.update(weighted_upper=float(val),exact=str(val),max_row=q,
                     ratio_to_threshold=float(val/(F(1,10000) if v else F(8,10000))))
        out["variation" if v else "center"]=meta
    (R/"budgets.json").write_text(json.dumps(out,indent=2),encoding="ascii")
    for name,results in out.items():
        for x in results:
            print(name,x["name"],x["substeps"],x["coefficients"],x["weighted_upper"],x["max_row"],flush=True)
if __name__=="__main__":main()
