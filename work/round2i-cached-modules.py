"""Split per-table certificates into independently kernel-checked square and order groups."""
from pathlib import Path
P=Path(__file__).resolve().parent.parent/'outputs'
h=['namespace HopfSpec.Round2iArc','open Round2hTaylor','set_option maxRecDepth 32768','set_option maxHeartbeats 0']
for s in range(32):
 for b in range(2):
  N=17+b; tag=f'{s}_{b}'; pre=f'Round2iRow{s:02}B{b}'
  a=['import Round2iCache',*h]
  a += [f'theorem pSq{tag} : ∀ n : Fin 19, storedSquare {s} {b} 0 n = primalSquare {s} {b} n := by decide +kernel']
  for j in range(4):
   a += [f'private theorem dSq{tag}_{j} : ∀ n : Fin 19, storedSquare {s} {b} {j+1} n = dirSquare {s} {b} {j} n := by decide +kernel']
  a += [f'theorem dSq{tag} (j : Fin 4) : ∀ n : Fin 19, storedSquare {s} {b} (j.val+1) n = dirSquare {s} {b} j n := by','  fin_cases j',*(f'  · exact dSq{tag}_{j}' for j in range(4)),'end HopfSpec.Round2iArc','']
  (P/(pre+'Cache.lean')).write_text('\n'.join(a),encoding='utf8')
  for level,(start,end) in enumerate([(0,9),(9,N)]):
   a=['import '+pre+'Cache',*h]
   for n in range(start,end):
    a += [f'theorem order{tag}_{n} : cachedBase {s} {b} {n} = true ∧ ∀ j, cachedDir {s} {b} j {n}=true := by decide +kernel']
   a+=['end HopfSpec.Round2iArc',''];(P/(pre+f'Grade{level}.lean')).write_text('\n'.join(a),encoding='utf8')
  a=['import '+pre+'Grade0','import '+pre+'Grade1',*h]
  a+=[f'private theorem initial{tag} : initialCheck physical (table {s} {b}) 16 64=true := by decide +kernel',
      f'private theorem initDir{tag} : ∀ j,dirInitialCheck (table {s} {b}) (dir {s} {b} j)=true := by decide +kernel']
  a += [f'theorem checked{tag} : dualCheck physical (table {s} {b}) (dir {s} {b}) (1/128) 16 64 {N} = true := by',
    f'  have c (n : Fin {N}) : cachedBase {s} {b} n=true ∧ ∀ j,cachedDir {s} {b} j n=true := by',
    '    fin_cases n',*(f'    · exact order{tag}_{n}' for n in range(N)),
    f'  apply assemble initial{tag}',f'  · intro n; rw [←cachedBase_eq pSq{tag}];exact (c n).1',
    f'  · intro j;refine ⟨initDir{tag} j,fun n=>?_⟩',f'    rw [←cachedDir_eq pSq{tag} (dSq{tag} j)];exact (c n).2 j',
    f'#print axioms checked{tag}','end HopfSpec.Round2iArc','']
  (P/(pre+'.lean')).write_text('\n'.join(a),encoding='utf8')
