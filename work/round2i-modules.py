"""Generate check declarations with unique names and a bounded kernel-evaluation cache per order."""
from pathlib import Path
P=Path(__file__).resolve().parent.parent/'outputs'
for s in range(32):
 for b in range(2):
  N=17+b
  mod=f'Round2iRow{s:02}B{b}'; tag=f'{s}_{b}'
  a=['import Round2iFastData','namespace HopfSpec.Round2iArc','open Round2hTaylor','set_option maxRecDepth 32768','set_option maxHeartbeats 0']
  a+=[f'private theorem initial{tag} : initialCheck physical (table {s} {b}) 16 64=true := by decide +kernel',
      f'private theorem initDir{tag} : ∀ j,dirInitialCheck (table {s} {b}) (dir {s} {b} j)=true := by decide +kernel']
  for n in range(N):
   a += [f'private theorem coeff{tag}_{n} : passBase {s} {b} {n}=true ∧ ∀ j, passDir {s} {b} j {n}=true := by decide +kernel']
  a += [f'theorem checked{tag} : dualCheck physical (table {s} {b}) (dir {s} {b}) (1/128) 16 64 {N} = true := by',
    f'  have c (n : Fin {N}) : passBase {s} {b} n=true ∧ ∀ j,passDir {s} {b} j n=true := by',
    '    fin_cases n']
  a+= [f'    · exact coeff{tag}_{n}' for n in range(N)]
  a+=[f'  exact assemble initial{tag} (fun n=>(c n).1) (fun j=>⟨initDir{tag} j,fun n=>(c n).2 j⟩)',f'#print axioms checked{tag}','end HopfSpec.Round2iArc','']
  (P/(mod+'.lean')).write_text('\n'.join(a),encoding='utf8')
a=[*(f'import Round2iRow{s:02}B{b}' for s in range(32) for b in range(2)),'namespace HopfSpec.Round2iArc','open Round2hTaylor','set_option maxRecDepth 32768']
for b,name in [(0,'checked_point'),(1,'checked_tube')]:
 a+=[f'theorem {name} (s : Fin 32) : dualCheck physical (table s {b}) (dir s {b}) (1/128) 16 64 {17+b} = true := by','  fin_cases s',*(f'  · exact checked{s}_{b}' for s in range(32)),f'#print axioms {name}']
a+=['end HopfSpec.Round2iArc',''];(P/'Round2iChecks.lean').write_text('\n'.join(a),encoding='utf8')
