from pathlib import Path
from hashlib import sha256
W=Path(__file__).resolve().parent
raw=(W/'round2i-671-dual.bin').read_bytes()
assert sha256(raw).hexdigest()=='b6d554a1e09b4492ef42672efa7afe729e917ca4a3a0fd0bfe4e136792b1c5bb'
def interval(s,b,t,k,n):
 i=48*2*(19*(k+6*(t+5*(b+2*s)))+n)
 return tuple(int.from_bytes(raw[i+48*d:i+48*(d+1)],'little')-2**383 for d in [0,1])
def mul(x,y):
 a=[l*r for l in x for r in y];return min(a),max(a)
result=bytearray()
for s in range(32):
 for b in range(2):
  for t in range(5):
   for n in range(19):
    terms=[mul(interval(s,b,t,0,k),interval(s,b,0,0,n-k)) for k in range(n+1)]
    if t:
     terms += [mul(interval(s,b,0,0,k),interval(s,b,t,0,n-k)) for k in range(n+1)]
    for component in zip(*terms):
     result.extend((sum(component)+2**767).to_bytes(96,'little'))
out=W/'round2i-square-cache.bin';out.write_bytes(result)
print(len(result),sha256(result).hexdigest())
