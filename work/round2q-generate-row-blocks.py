from pathlib import Path
import re
w=Path(__file__).resolve().parent
out=w.parent/'outputs'
A=(w/'round2d-A.f64le').read_bytes()
def save(n,s):
    loc=out if n=='Round2qDataRows42' else w/'round2q-row-proofs'
    loc.mkdir(exist_ok=True)
    p=loc/(n+'.lean')
    if not p.exists() or p.read_text(encoding='utf-8-sig')!=s:p.write_text(s,encoding='utf8')
for g in range(43):
    name=f'Round2qDataRows{g:02}'
    rows=[(64*g+t)%2708 for t in range(64)]
    suffix=[int.from_bytes(A[(q*2708+2690)*8:(q+1)*2708*8],'little') for q in rows]
    s=['import Round2qDataCore','import Round2oLeftGainCore','namespace HopfSpec.MixedReport.LastRow','open FrozenMatching LeftArc.WeightedBatch','set_option maxHeartbeats 0','set_option maxRecDepth 65000','private def suffix : Array ℕ := #[']
    s.append(',\n'.join(hex(v) for v in suffix)+']')
    for j in range(4):
        q=f'(leftGroupRow {g} ⟨{16*j}+t.val,by omega⟩)'
        v=f'suffix[{16*j}+t.val]!'
        s += [f'private theorem raw{j} : ∀ t : Fin 16, short {q} = {v} := by decide +kernel',
              f'private theorem ok{j} : ∀ t : Fin 16, envelope {v} (rowWeight {q}) := by decide +kernel',
              f'private theorem part{j} (t : Fin 16) : good {q} := short_sound _ _ (raw{j} t) (ok{j} t)']
    s += [f'theorem batch{g:02} (t : Fin 64) : good (leftGroupRow {g} t) := by',
          '  let u : Fin 16 := ⟨t.val%16,Nat.mod_lt _ (by decide)⟩']
    for j in range(4):
        if j<3:s += [f'  by_cases h{j} : t.val<{16*(j+1)}']
        pad='  · ' if j<3 else '  '
        s += [pad+f'have e : (⟨{16*j}+u.val,by omega⟩ : Fin 64) = t := Fin.ext (by dsimp [u]; omega)',
              ('    ' if j<3 else '  ')+f'exact e ▸ part{j} u']
    s.append('end HopfSpec.MixedReport.LastRow')
    source='\n'.join(s)+'\n'
    if g != 42:
        # The fixed 2q audit includes group 42. Other groups need globally unique
        # declaration names because the kernel creates public nested proof constants.
        source=re.sub(r'\b(suffix|(?:raw|ok|part)[0-3])\b',lambda m:f'g{g:02}_{m[0]}',source)
    save(name,source)
s=[f'import Round2qDataRows{i:02}' for i in range(43)]
s+=['namespace HopfSpec.MixedReport.LastRow','open FrozenMatching LeftArc.WeightedBatch','theorem every_row (q : Row) : good q := by','  have table (g : Fin 43) : ∀ t : Fin 64, good (leftGroupRow g t) := by','    fin_cases g']
s += [f'    · exact batch{i:02}' for i in range(43)]
s += ['  let g : Fin 43 := ⟨q.val/64,by have := q.isLt; omega⟩','  let t : Fin 64 := ⟨q.val%64,Nat.mod_lt _ (by decide)⟩','  have e : leftGroupRow g t = q := Fin.ext (by change (64*(q.val/64)+q.val%64)%2708=q.val; rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])','  exact e ▸ table g t','','theorem all_center (H : SegmentEndpoints) (p : NodeArray)','    (h : ∀ j k, |H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k-(mid j k : ℝ)| ≤ 1/10^20)','    (q : Row) : |fourJumpAction (recenteredEndpoints H) p q| < (3/1000 : ℝ) :=','  apply_good H p h q (every_row q)','','#print axioms all_center','end HopfSpec.MixedReport.LastRow']
save('Round2qDataAll','\n'.join(s)+'\n')

