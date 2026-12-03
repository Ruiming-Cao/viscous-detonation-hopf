import HopfSpec.ODEEnclosure
import Mathlib.Analysis.Calculus.Deriv.MeanValue

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec.QuadraticPicardBox

private def clip {d : ℕ} (lo hi x : Fin d → ℝ) : Fin d → ℝ :=
  fun i => max (lo i) (min (hi i) (x i))

private theorem clip_mem {d : ℕ} {lo hi : Fin d → ℝ} (h : lo≤hi)
    (x : Fin d → ℝ) : clip lo hi x ∈ Icc lo hi :=
  ⟨fun _ => le_max_left _ _,fun i => max_le (h i) (min_le_left _ _)⟩

private theorem clip_eq {d : ℕ} {lo hi x : Fin d → ℝ} (h : x∈Icc lo hi) :
    clip lo hi x=x := by
  funext i
  exact (show max (lo i) (min (hi i) (x i))=x i by rw [min_eq_right (h.2 i),max_eq_right (h.1 i)])

private theorem clip_lip {d : ℕ} (lo hi : Fin d → ℝ) : LipschitzWith 1 (clip lo hi) := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [NNReal.coe_one,one_mul,dist_eq_norm,dist_eq_norm]
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro i
  have scalar : LipschitzWith 1 (fun s : ℝ => max (lo i) (min (hi i) s)) :=
    (LipschitzWith.id.const_min (hi i)).const_max (lo i)
  simpa [clip,dist_eq_norm] using (scalar.dist_le_mul (x i) (y i)).trans
    (mul_le_mul_of_nonneg_left (dist_le_pi_dist x y i) (by norm_num))

/-- A rectangular enclosure for a true autonomous trajectory in the sup norm.
    The mean-value time may depend on the coordinate; the solution is shared. -/
theorem exists_solution {d : ℕ} {lo hi x₀ : Fin d → ℝ} {F : (Fin d → ℝ) → (Fin d → ℝ)}
    {H C : ℝ} {L : ℝ≥0} (hH : 0≤H) (xmem : x₀∈Icc lo hi)
    (lip : LipschitzOnWith L F (Icc lo hi)) (bound : ∀ y ∈ Icc lo hi, ‖F y‖≤C)
    (tube : ∀ y ∈ Icc lo hi, ∀ t ∈ Icc 0 H, x₀+t • F y ∈ Icc lo hi) :
    ∃ u : ℝ → (Fin d → ℝ), u 0=x₀ ∧ solvesOn (fun _ => F) u 0 H ∧
      ∀ t ∈ Icc 0 H, u t ∈ Icc lo hi := by
  let G y := F (clip lo hi y)
  have cm := clip_mem (le_trans xmem.1 xmem.2)
  have gl : LipschitzWith L G := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    exact (lip.dist_le_mul _ (cm x) _ (cm y)).trans (mul_le_mul_of_nonneg_left
      (by simpa using (clip_lip lo hi).dist_le_mul x y) L.coe_nonneg)
  have hC : 0≤C := (norm_nonneg _).trans (bound x₀ xmem)
  have p : IsPicardLindelof (fun _ => G) 0 0 H x₀ L (C*H) C := {
    ht₀ := ⟨le_rfl,hH⟩, hR := mul_nonneg hC hH, lipschitz := fun _ _ => gl.lipschitzOnWith
    cont := fun _ _ => continuousOn_const, norm_le := fun _ _ y _ => bound _ (cm y)
    C_mul_le_R := by simp [max_eq_left hH] }
  obtain ⟨u,initial,sol⟩ := p.exists_forall_hasDerivWithinAt_Icc_eq
  have inside t (ht : t∈Icc 0 H) : u t∈Icc lo hi := by
    rcases eq_or_lt_of_le ht.1 with eqn|htpos
    · simpa only [←eqn,initial] using xmem
    have sub : Icc 0 t ⊆ Icc 0 H := Icc_subset_Icc_right ht.2
    have coordinate (j : Fin d) : lo j≤u t j ∧ u t j≤hi j := by
      let f s := u s j
      let df s := G (u s) j
      have dc s (hs : s∈Icc 0 t) : HasDerivWithinAt f (df s) (Icc 0 t) s :=
        ((hasDerivWithinAt_pi.mp (sol s (sub hs))) j).mono sub
      have smooth s (hs : s∈Ioo 0 t) : HasDerivAt f (df s) s :=
        (dc s (Ioo_subset_Icc_self hs)).hasDerivAt (Icc_mem_nhds hs.1 hs.2)
      obtain ⟨s,_,hs⟩ := exists_hasDerivAt_eq_slope f df htpos
        (fun s hs => (dc s hs).continuousWithinAt) smooth
      change G (u s) j=(u t j-u 0 j)/(t-0) at hs
      rw [sub_zero,initial,eq_div_iff htpos.ne'] at hs
      have q := tube _ (cm (u s)) t ht
      have e : (x₀+t • F (clip lo hi (u s))) j=u t j := by
        change x₀ j+t*G (u s) j=u t j
        linarith only [hs]
      exact ⟨(q.1 j).trans_eq e,e.symm.trans_le (q.2 j)⟩
    exact ⟨fun j => (coordinate j).1,fun j => (coordinate j).2⟩
  refine ⟨u,initial,fun t ht => ?_,inside⟩
  simpa only [G,clip_eq (inside t ht)] using sol t ht

#print axioms exists_solution
end HopfSpec.QuadraticPicardBox
