from pathlib import Path
h=Path(__file__).resolve().parent
prefix='Round2vGainPart'
last=43
for part,gs in enumerate([range(i,min(i+7,last)) for i in range(0,last,7)]):
    L=['import Round2vGain']+[f'import Round2qDataRows{g:02}' for g in gs]
    L+=['namespace HopfSpec.MixedReport.LastRow','open FrozenMatching LeftArc.WeightedBatch FourGain',
        'set_option maxHeartbeats 0','set_option maxRecDepth 10000']
    for g in gs:
        ns=f'g{g:02}_' if g<42 else ''
        sf=ns+'suffix'; raw=[ns+f'raw{i}' for i in range(4)]
        L.append(f'open private {sf} '+' '.join(raw)+f' from Round2qDataRows{g:02}')
        for s in range(4):
            row=f'(leftGroupRow {g} ⟨{16*s}+t.val,by omega⟩)'
            packed=f'{sf}[{16*s}+t.val]!'
            L+= [f'private theorem pass{g}_{s} : ∀ t : Fin 16, shortGain {packed} (rowWeight {row}) ≤ 2631754 := by decide +kernel',
                 f'private theorem v{g}_{s} (t : Fin 16) : gainQ {row} ≤ 2631754 :=',
                 f'  (gainQ_short _ _ ({raw[s]} t)).trans_le (pass{g}_{s} t)']
        L += [f'theorem gainBatch{g:02} (t : Fin 64) : gainQ (leftGroupRow {g} t) ≤ 2631754 := by',
              '  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩']
        for s in range(4):
            if s<3:L.append(f'  by_cases h{s} : t.val<{16*(s+1)}')
            a='  · ' if s<3 else '  '
            L += [a+f'have e : (⟨{16*s}+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)',
                  ('    ' if s<3 else '  ')+f'exact e ▸ v{g}_{s} u']
    L+=['end HopfSpec.MixedReport.LastRow']
    (h/f'{prefix}{part}.lean').write_text('\n'.join(L)+'\n',encoding='utf8')
L=[f'import {prefix}{i}' for i in range(7)]
L+=['namespace HopfSpec.MixedReport.FourGain','open FrozenMatching LeftArc.WeightedBatch LastRow',
    'theorem gain_bound (q : Row) : gainQ q ≤ 2631754 := by',
    '  have table (g : Fin 43) : ∀ t : Fin 64, gainQ (leftGroupRow g t) ≤ 2631754 := by','    fin_cases g']
L+=[f'    · exact gainBatch{g:02}' for g in range(43)]
L+=['  let g : Fin 43 := ⟨q.val/64,by have := q.isLt; omega⟩',
    '  let t : Fin 64 := ⟨q.val%64,Nat.mod_lt _ (by decide)⟩',
    '  have e : leftGroupRow g t = q := Fin.ext (by change (64*(q.val/64)+q.val%64)%2708=q.val; rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])',
    '  exact e ▸ table g t','end HopfSpec.MixedReport.FourGain']
(h/'Round2vGainChecked.lean').write_text('\n'.join(L)+'\n',encoding='utf8')
