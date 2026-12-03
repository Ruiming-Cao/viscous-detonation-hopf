"""Create exact dyadic coefficient witnesses for arc 671, center substep 0."""
from fractions import Fraction as Q
from decimal import Decimal, localcontext
from pathlib import Path
from hashlib import sha256
from math import floor,ceil
import struct
W=Path(__file__).resolve().parent
P=W.parent/'outputs'; scale=2**320
def pt(a):return (Q(a),Q(a))
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[1],-x[0])
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 v=[a*b for a in x for b in y];return min(v),max(v)
def scaled(a,x):return mul(pt(a),x)
def out(x):return Q(floor(x[0]*scale),scale),Q(ceil(x[1]*scale),scale)
def inv(x):assert x[0]>0;return (1/x[1],1/x[0])
def exp(x):
 with localcontext() as ctx:
  ctx.prec=130
  return out(tuple(Q((Decimal(a.numerator)/Decimal(a.denominator)).exp())+i*Q(1,10**100) for a,i in zip(x,[-1,1])))
def conv(x,y,n):return sumiv(mul(x[j],y[n-j]) for j in range(n+1))
def sumiv(seq):
 x=pt(0)
 for z in seq:x=add(x,z)
 return x
V=tuple(map(Q,['.256021309485055003498814297118','.256021309485055003498814297119']))
T=tuple(map(Q,['.9683221204539823687079956712','.9683221204539823687079956713']))
rate=Q('9.05296050884126'),Q('9.05296050884129')
press=pt('.01246');G=sub(T,pt('.0664'));A=scaled(20,add(sub(pt(1),scaled(2,V)),press));C=mul(scaled(20,V),sub(sub(V,pt(1)),press));E=sub(sub(scaled('1.5',V),pt(1)),press)
def build(iv):
 X=[[v] for v in iv];R=[];B=[];sq=[];v2=[];en=[]
 for n in range(23):
  u,e,z,j=X
  R.append(out(inv(add(G,e[0]))) if n==0 else out(mul(neg(R[0]),sumiv(mul(e[l],R[n-l]) for l in range(1,n+1)))))
  B.append(exp(scaled('-2.5',R[0])) if n==0 else out(scaled(Q('-2.5')/n,sumiv(mul(scaled(l,R[l]),B[n-l]) for l in range(1,n+1)))))
  if n==22: break
  sq.append(conv(u,u,n));v2.append(add(add(sq[n],mul(scaled(2,V),u[n])),mul(V,V) if n==0 else pt(0)))
  fuel=scaled('.62',add(z[n],j[n]));en.append(add(sub(sub(mul(E,u[n]),e[n]),fuel),scaled('.5',sq[n])))
  dz=scaled(20,conv(v2,j,n))
  f=[sub(sub(mul(A,u[n]),scaled(4,e[n])),scaled(20,sq[n])),add(sub(mul(C,u[n]),mul(scaled(20,V),add(e[n],fuel))),scaled(20,conv(u,en,n))),dz,sub(mul(rate,conv(B,z,n)),dz)]
  for x,fx in zip(X,f):x.append(out(scaled(Q(1,128*(n+1)),fx)))
 return X+[R,B]
raw=(W/'round2h-671-center.bin').read_bytes()
assert sha256(raw).hexdigest()=='2611669255225e3baead68d5b8279a443d9f194b9c2fd7c4956e56d90e35c43e'
def encode(a):
 z=a*scale;assert z.denominator==1
 return (int(z)+2**383).to_bytes(48,'little')
all_steps=bytearray()
for step in range(32):
 ofs=step*4*8*72
 vals=[Q(int.from_bytes(raw[j:j+72],'little')-2**575,2**512) for j in range(ofs,ofs+4*8*72,72)]
 ival=list(zip(vals[::2],vals[1::2]));ini=build(ival[:4]);tube=build(ival[4:8])
 for k in range(4):
  for q,reported in [(tube[k][22],ival[8+k]),(add(sumiv(ini[k][:22]),tube[k][22]),ival[12+k])]:
   assert reported[0]<=q[0]<=q[1]<=reported[1],(step,k,q,reported)
 buf=b''.join(encode(e) for t in [ini,tube] for seq in t for lohi in seq for e in lohi)
 if step==0: (W/'round2h-671-first-taylor.bin').write_bytes(buf)
 all_steps.extend(buf)
(W/'round2h-671-all-taylor.bin').write_bytes(all_steps)
print('All 32x4 22nd remainders and endpoints enclosed: '+sha256(all_steps).hexdigest())
