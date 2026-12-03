from pathlib import Path
P=Path('outputs')
for s in range(32):
 for b in range(2):
  pref=f'Round2hTaylorArc{s:02}B{b}'
  a=['import Round2hTaylorFast', 'namespace HopfSpec.Round2hTaylor.Arc671','set_option maxHeartbeats 0','set_option maxRecDepth 32768']
  # Keep each arithmetic decision small, so that Lean can release its evaluation cache.
  a+=[f'theorem init{s}_{b} : initialCheck physical (table {s} {b}) 16 64 = true := by decide +kernel']
  for n in range(22):
   a += [f'private theorem order{s}_{b}_{n} : fastStep {s} {b} {n} = true := by decide +kernel']
  a += [f'theorem numeric{s}_{b} : check physical (table {s} {b}) (1/128) 16 64 22 = true := by',
    '  simp only [check,Bool.and_eq_true,decide_eq_true_eq]',f'  refine ⟨init{s}_{b},?_⟩','  intro n',
    '  rw [←fastStep_eq]','  fin_cases n']
  a+= [f'  · exact order{s}_{b}_{n}' for n in range(22)]
  a+= [f'#print axioms numeric{s}_{b}','end HopfSpec.Round2hTaylor.Arc671','']
  (P/(pref+'.lean')).write_text('\n'.join(a),encoding='utf8')
