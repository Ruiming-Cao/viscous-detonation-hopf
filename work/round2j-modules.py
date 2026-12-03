"""Generate explicit kernel decisions for all four arcs of the first mixed schedule."""
import argparse
import json
from pathlib import Path
WORK=Path(__file__).resolve().parent
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--manifest',type=Path,default=WORK/'round2j-data.json')
parser.add_argument('--center-orders',help='Optional comma-separated orders by arc for padded center records. Adapter must expose cOrder.')
parser.add_argument('--arcs',type=int,default=4)
parser.add_argument('--file-prefix',default='Round2j')
parser.add_argument('--namespace',default='HopfSpec.Round2jArc')
parser.add_argument('--data-module',default='Round2jFastData')
parser.add_argument('--output',type=Path,default=WORK.parent/'outputs')
cfg=parser.parse_args()
meta=json.loads(cfg.manifest.read_text(encoding='utf8'))
orders=tuple(map(int,cfg.center_orders.split(','))) if cfg.center_orders else ()
assert not orders or len(orders)==cfg.arcs
orderC=max(orders) if orders else meta['center']['order']
orderV=meta['variation']['order']
count=meta['center']['steps']
assert count==meta['variation']['steps'] and 0<orderV<=orderC and count>0 and cfg.arcs>0
arcRange=range(cfg.arcs); stepRange=range(count); P=cfg.output
P.mkdir(parents=True,exist_ok=True)
H=['namespace '+cfg.namespace,'open Round2hTaylor Round2jEngine','set_option maxRecDepth 32768','set_option maxHeartbeats 0']
for i in arcRange:
 for s in stepRange:
  for b in range(2):
   tag=f'{i}_{s}_{b}'; args=f'{i} {s} {b}'; mod=f'{cfg.file_prefix}Row{i}S{s}B{b}'
   N=(orders[i] if orders else orderC)-1+b;M=orderV-1+b
   a=['import '+cfg.data_module,*H,
      f'theorem cs{tag} : ∀ m : Fin {orderC+1},square {args} 0 m=sq (fc {args}) m := by decide +kernel',
      f'theorem vs{tag} : ∀ m : Fin {orderV+1},vsq {args} 0 m=sq (fv {args} 0) m := by decide +kernel']
   for j in range(4):
    a+=[f'private theorem e{tag}_{j} : ∀ m : Fin {orderV+1},vsq {args} {j+1} m=dsq (fv {args} 0) (fv {args} {j+1}) m := by decide +kernel']
   a += [f'theorem ds{tag} (j:Fin 4) : ∀ m : Fin {orderV+1},vsq {args} (j.val+1) m=dsq (fv {args} 0) (fv {args} (j.val+1)) m := by','  fin_cases j',*(f'  · exact e{tag}_{j}' for j in range(4)),
         f'theorem ci{tag} : initialCheck physical (cTable {args}) 16 64=true := by decide +kernel',
         f'theorem vi{tag} : initialCheck physical (table {args}) 16 64=true := by decide +kernel',
         f'theorem di{tag} : ∀ j,dirInitialCheck (table {args}) (dir {args} j)=true := by decide +kernel']
   c=['import '+mod+'Start',*H]
   for n in range(N):
    d=a if n<6 else c
    d+=[f'theorem c{tag}_{n} : cc {args} {n}=true := by decide +kernel']
    if n<M:
     d+=[f'theorem v{tag}_{n} : vc {args} {n}=true ∧ ∀ j,tangent {args} j {n}=true := by decide +kernel']
   a+=['end '+cfg.namespace,'']
   (P/(mod+'Start.lean')).write_text('\n'.join(a),encoding='utf8')
   c += [f'theorem center{tag} : Round2hTaylor.check physical (cTable {args}) (1/{4*count}) 16 64 {N}=true := by',
         f'  apply center_sound cs{tag} ci{tag}','  intro n;fin_cases n',*(f'  · exact c{tag}_{n}' for n in range(N)),
         f'theorem variation{tag} : dualCheck physical (table {args}) (dir {args}) (1/{4*count}) 16 64 {M}=true := by',
         f'  have h (n : Fin {M}) : vc {args} n=true ∧ ∀ j,tangent {args} j n=true := by',
         '    fin_cases n',*(f'    · exact v{tag}_{n}' for n in range(M)),
         f'  exact variation_sound vs{tag} ds{tag} vi{tag} di{tag} (fun n=>(h n).1) (fun n=>(h n).2)',
         f'#print axioms center{tag}',f'#print axioms variation{tag}','end '+cfg.namespace,'']
   (P/(mod+'.lean')).write_text('\n'.join(c),encoding='utf8')
a=[*(f'import {cfg.file_prefix}Row{i}S{s}B{b}' for i in arcRange for s in stepRange for b in range(2)),*H]
for term in ['center','variation']:
 for b in range(2):
  name=term+'_'+['point','tube'][b]
  form=(f'Round2hTaylor.check physical (cTable i s {b})' if term=='center' else f'dualCheck physical (table i s {b}) (dir i s {b})')
  N=(orderC-1 if term=='center' else orderV-1)+b
  if orders and term=='center':N='(cOrder i)' if b else '(cOrder i-1)'
  a += [f'theorem {name} (i : Fin {cfg.arcs}) (s : Fin {count}) : {form} (1/{4*count}) 16 64 {N}=true := by','  fin_cases i <;> fin_cases s',
    *(f'  · exact {term}{i}_{s}_{b}' for i in arcRange for s in stepRange), f'#print axioms {name}']
a+=['end '+cfg.namespace,'']
(P/(cfg.file_prefix+'Checks.lean')).write_text('\n'.join(a),encoding='utf8')
