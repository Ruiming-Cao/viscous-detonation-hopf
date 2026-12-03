import Round2uPhysical
noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open Set Metric LeftArc.WeightedBatch

def atGroup (g : Fin 85) (t : Fin 32) : Row := ⟨(32*g.val+t.val)%2708,Nat.mod_lt _ (by decide)⟩

theorem rows_of_groups (h : ∀ g t, (∑ j : Row, |coeff (atGroup g t) j|) ≤ 8/10^11)
    (q : Row) : (∑ j : Row, |coeff q j|) ≤ 8/10^11 := by
  let g : Fin 85 := ⟨q.val/32,by have := q.isLt; omega⟩
  let t : Fin 32 := ⟨q.val%32,Nat.mod_lt _ (by decide)⟩
  have eq : atGroup g t = q := Fin.ext (by
    change (32*(q.val/32)+q.val%32)%2708=q.val
    rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])
  exact eq ▸ h g t

theorem orbit_given_rows (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {β : ℝ} (hb : 0≤β) (room : (8/10^11:ℝ)+β<109927979/10^9)
    (rows : ∀ q : Row, (∑ j : Row, |coeff q j|) ≤ 8/10^11)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) : HasMatchedOrbit := by
  apply orbit_from_rational_rows reports (α:=(8/10^11:ℚ)) hb _ rows variation
  simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using room
end HopfSpec.MixedReport.FrozenRows.RowBatch
