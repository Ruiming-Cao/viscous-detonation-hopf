"""Exact numerators for the quadratic convolution and its directional derivatives."""
from hashlib import sha256
from pathlib import Path
import argparse
import json
w=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--prefix',default='round2j',help='Same file prefix as the data manifest and input tables.')
parser.add_argument('--center-table-order',type=int,help='Storage order for a padded variable-order center table.')
parser.add_argument('--steps',type=int,help='Substep count when reading a replay manifest without an explicit count.')
parser.add_argument('--dir',type=Path,default=w)
parser.add_argument('--output',type=Path)
cfg=parser.parse_args()
manifest=json.loads((cfg.dir/(cfg.prefix+'-data.json')).read_text())
steps=manifest['center'].get('steps',cfg.steps)
assert steps>0 and steps==manifest['variation'].get('steps',cfg.steps)
data=[]
for kind in ['center','variation']:
 body=(cfg.dir/f'{cfg.prefix}-{kind}-table.bin').read_bytes()
 assert sha256(body).hexdigest()==manifest[kind]['files']['table']['sha256']
 P=(cfg.center_table_order if kind=='center' and cfg.center_table_order else (manifest[kind].get('order') or max(manifest[kind]['orders'])))+1
 K=1 if kind=='center' else 5
 data.append((body,K,P))
result=bytearray()
body,K,P=data[0]
arc_bytes=steps*2*K*6*P*96
assert len(body)%arc_bytes==0
arcs=len(body)//arc_bytes
assert all(len(body)==arcs*steps*2*K*6*P*96 for body,K,P in data)
for i in range(arcs):
 for s in range(steps):
  for b in range(2):
   for body,K,P in data:
    def x(t,n):
     p=96*(P*(6*(t+K*(b+2*(s+steps*i))))+n)
     return [int.from_bytes(body[p+d:p+d+48],'little')-2**383 for d in [0,48]]
    def mul(a,b):
     products=[v*w for v in a for w in b];return min(products),max(products)
    for t in range(K):
     for n in range(P):
      terms=[mul(x(t,j),x(0,n-j)) for j in range(n+1)]
      if t:terms.extend(mul(x(0,j),x(t,n-j)) for j in range(n+1))
      for side in zip(*terms):result.extend((sum(side)+2**767).to_bytes(96,'little'))
p=cfg.output or cfg.dir/(cfg.prefix+'-squares.bin');p.write_bytes(result)
print(len(result),sha256(result).hexdigest())
