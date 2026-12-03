"""Make exact state and directional Taylor tables from two frozen VFLOW001 traces."""
import gzip,struct,json,hashlib,importlib.util
from pathlib import Path
W=Path(__file__).resolve().parent
R=W/"round2i-lower-budget"/"traces"
spec=importlib.util.spec_from_file_location("previous",W/"round2i-671-dual.py")
q=importlib.util.module_from_spec(spec);spec.loader.exec_module(q)
Q=q.Q

def series(iv,h,p):
    X=[[tuple([iv[k]]+[iv[4+4*k+j] for j in range(4)])] for k in range(4)]
    u,e,z,j=X;R=[];B=[];uu=[];vv=[];en=[]
    for n in range(p+1):
        if n==0:
            r=q.out(q.inv(q.add(q.G,e[0][0])));br=q.exp(q.scaled('-2.5',r))
            R.append((r,)+tuple(q.out(q.mul(q.mul(q.scaled(-1,r),r),v)) for v in e[0][1:]))
            B.append((br,)+tuple(q.out(q.mul(br,q.scaled('-2.5',d))) for d in R[0][1:]))
        else:
            R.append(q.jo(q.jc(q.pt(-1),q.jm(R[0],q.jsum(q.jm(e[k],R[n-k]) for k in range(1,n+1))))))
            B.append(q.jo(q.jc(q.pt(Q(-5,2*n)),q.jsum(q.jm(q.jc(q.pt(k),R[k]),B[n-k]) for k in range(1,n+1)))))
        if n==p:break
        uu.append(q.conv(u,u,n))
        vv.append(q.ja(q.ja(uu[n],q.jc(q.scaled(2,q.V),u[n])),q.pure(q.mul(q.V,q.V) if n==0 else q.Z)))
        ej=q.jc(q.heat,q.ja(z[n],j[n]))
        en.append(q.ja(q.js(q.js(q.jc(q.E,u[n]),e[n]),ej),q.jc(q.pt('.5'),uu[n])))
        dz=q.jc(q.pt(20),q.conv(vv,j,n))
        f=[q.js(q.js(q.jc(q.A,u[n]),q.jc(q.pt(4),e[n])),q.jc(q.pt(20),uu[n])),
           q.ja(q.js(q.jc(q.C,u[n]),q.jc(q.scaled(20,q.V),q.ja(e[n],ej))),q.jc(q.pt(20),q.conv(u,en,n))),
           dz,q.js(q.jc(q.K,q.conv(B,z,n)),dz)]
        for seq,v in zip(X,f):seq.append(q.jo(q.jc(q.pt(h/(n+1)),v)))
    return X+[R,B]

def decode(b):
    sign=b[0];e=int.from_bytes(b[1:5],"little",signed=True);m=int.from_bytes(b[5:],"little")
    if sign==0:assert e==m==0;return Q(0)
    assert sign in [1,2] and m.bit_length()==144
    return (m if sign==1 else -m)*Q(2)**e

def word(x,grid,width):
    k=x*(1<<grid)
    assert k.denominator==1,(str(x),grid)
    return (int(k)+(1<<(width-1))).to_bytes(width//8,"little")

def gen(kind,start=464,count=4,prefix="round2j",pad=None):
    chunks=json.loads((R/"manifest.json").read_text())[kind]["chunks"]
    traces={};orders=[]
    tabs=bytearray();stages=bytearray();slack={};trps=[]
    for i in range(count):
        idx=start+i
        matches=[c for c in chunks if c["arcs"][0]<=idx<c["arcs"][1]]
        assert len(matches)==1
        info=matches[0];lo,hi=info["arcs"];n=info["steps"];p=info["order"]
        assert n in (8,16) and (pad is None or pad>=p)
        if lo not in traces:
            body=(R/info["path"]).read_bytes();assert hashlib.sha256(body).hexdigest()==info["sha256"]
            data=gzip.decompress(body)
            dim=4 if kind=="center" else 20
            assert struct.unpack_from("<8s6I",data)==(b"VFLOW001",144,dim,lo,hi-lo,n,p)
            traces[lo]=(data,info["sha256"])
        data=traces[lo][0];dim=4 if kind=="center" else 20;orders.append(p)
        for s in range(n):
            def stage(b):
                pos=32+((((idx-lo)*n+s)*4+b)*dim)*46
                words=[decode(data[j:j+23]) for j in range(pos,pos+46*dim,23)]
                for x in words:stages.extend(word(x,512,576))
                return list(zip(words[::2],words[1::2]))
            x,b,t,y=[stage(a) for a in range(4)]
            t0,t1=[series(v+([q.Z]*16 if dim==4 else []),Q(1,4*n),p) for v in (x,b)]
            for tab in [t0,t1]:
                for col in range(1 if dim==4 else 5):
                    for seq in tab:
                        for cell in seq:
                            for v in cell[col]:tabs.extend(word(v,320,384))
                        if pad is not None:tabs.extend(word(Q(0),320,384)*(2*(pad-p)))
            for k in range(dim):
                comp,col=(k,0) if k<4 else ((k-4)//4,1+(k-4)%4)
                a=t1[comp][p][col]
                e=q.add(q.ivsum(t0[comp][m][col] for m in range(p)),a)
                f=t1[comp][1][col]
                for tag,(l,h),(L,H) in [('tail',a,t[k]),('exit',e,y[k]),('strict',q.add(x[k],(min(0,f[0]),max(0,f[1]))),b[k])]:
                    mm=min(l-L,H-h)
                    assert mm>0 if tag=="strict" else mm>=0,(kind,idx,s,k,tag,str(mm))
                    if tag not in slack or mm<slack[tag][0]:slack[tag]=(mm,i,s,k)
            if dim==20 and s==0:trps.append(max(y[5][0]-y[8][1],y[8][0]-y[5][1]))
    files={}
    for k,blob in (('table',tabs),('stages',stages)):
        f=W/f'{prefix}-{kind}-{k}.bin';f.write_bytes(blob)
        files[k]={'bytes':len(blob),'sha256':hashlib.sha256(blob).hexdigest()}
    return dict(files=files,order=p if len(set(orders))==1 else orders,steps=n,
                minimum_slack={k:[str(a),float(a),i+start,s,c] for k,(a,i,s,c) in slack.items()},
                wrong_transpose_gaps=[float(t) for t in trps],
                trace_sha256=next(iter(traces.values()))[1] if len(traces)==1 else [x[1] for x in traces.values()])

if __name__=="__main__":
    report={k:gen(k) for k in ("center","variation")}
    (W/"round2j-data.json").write_text(json.dumps(report,indent=2))
    print(json.dumps(report),flush=True)
