import HopfSpec.Statement
import HopfSpec.ShootingCertificate

noncomputable section
namespace HopfSpec

private theorem onset_parameter_le {b : SpectralData} {c ω d ν : ℝ}
    (h : onset b c ω) (g : onset b d ν) : c ≤ d := by
  apply le_of_not_gt
  intro earlier
  obtain ⟨_, _, _, stable, _⟩ := h
  obtain ⟨hd, positive, _, _, _, neutral, _⟩ := g
  have hz := (stable d ⟨hd.1.le, earlier⟩).2 (iw ν) (by simp [iw]) neutral.1
  have eqn : ν = 0 := by simpa [iw] using congrArg Complex.im hz
  exact positive.ne' eqn

/-- Both the first parameter and its positive frequency are determined by onset itself. -/
theorem onset_pair_unique {b : SpectralData} {c ω d ν : ℝ}
    (h : onset b c ω) (g : onset b d ν) : d = c ∧ ν = ω := by
  have hc := le_antisymm (onset_parameter_le g h) (onset_parameter_le h g)
  subst d
  obtain ⟨_, pos, _, _, _, _, _, roots, _⟩ := h
  obtain ⟨_, pos', _, _, _, neutral, _⟩ := g
  refine ⟨rfl, ?_⟩
  rcases roots (iw ν) (by simp [iw]) neutral.1 with zero | same | opposite
  · have eqn : ν = 0 := by simpa [iw] using congrArg Complex.im zero
    exact (pos'.ne' eqn).elim
  · simpa [iw] using congrArg Complex.im same
  · have eqn : ν = -ω := by simpa [iw] using congrArg Complex.im opposite
    linarith

/-- The original bound witnesses, profile, Evans representative and periodic branch are shared. -/
theorem forFamilyWithBounds_iff_onset_saturation_stability (p : ℝ → Profile) (lo hi : ℚ) :
    ForFamilyWithBounds p lo hi ↔
      ∃ D : ℝ → ℂ → ℂ, let b : SpectralData := ⟨p, D⟩
        benchmark b ∧ ∃ c ω : ℝ, onset b c ω ∧
          ∃ h : Branch, saturation b c ω h lo hi ∧ stability h := by
  constructor
  · rintro ⟨D, hb, c, ω, hon, _, branch⟩
    exact ⟨D, hb, c, ω, hon, branch⟩
  · rintro ⟨D, hb, c, ω, hon, branch⟩
    exact ⟨D, hb, c, ω, hon, fun _ _ g => onset_pair_unique hon g, branch⟩

open Set Metric in
/-- Finite-dimensional Newton certificate on a ball, with an invertible preconditioner.
The fixed point is the one constructed by mathlib's Banach theorem. Compare
ShootingCertificate.shooting_certificate and van den Berg–Sheombarsing, Theorem 4.9. -/
theorem finite_matching_certificate {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [FiniteDimensional ℝ E] {F : E → E} {J : E → E →L[ℝ] E}
    {c : E} {r : ℝ} (hr : 0 ≤ r) (A : E ≃L[ℝ] E) (k : NNReal) (hk : k < 1)
    (der : ∀ p ∈ closedBall c r, HasFDerivWithinAt F (J p) (closedBall c r) p)
    (center : ‖A (F c)‖ ≤ (1-(k:ℝ))*r)
    (jac : ∀ p ∈ closedBall c r, ‖ContinuousLinearMap.id ℝ E -
      A.toContinuousLinearMap.comp (J p)‖ ≤ (k:ℝ)) :
    (∃! p, p ∈ closedBall c r ∧ F p = 0) ∧
    ∀ p ∈ closedBall c r, Function.Bijective (J p) ∧
      ∀ v, (1-(k:ℝ))*‖v‖ ≤ ‖A.toContinuousLinearMap‖*‖J p v‖ := by
  let B := closedBall c r
  let step (p : E) := p-A (F p)
  let V (p : E) := ContinuousLinearMap.id ℝ E-A.toContinuousLinearMap.comp (J p)
  have d p (hp : p ∈ B) : HasFDerivWithinAt step (V p) B p :=
    (hasFDerivAt_id p).hasFDerivWithinAt.sub (A.toContinuousLinearMap.hasFDerivAt.comp_hasFDerivWithinAt p (der p hp))
  have lip : LipschitzOnWith k step B := (convex_closedBall c r).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    d (fun p hp => NNReal.coe_le_coe.mp (jac p hp))
  have hc : c ∈ B := mem_closedBall_self hr
  have offset : dist (step c) c ≤ (1-(k:ℝ))*r := by simpa [step,dist_eq_norm] using center
  have maps : MapsTo step B B := by
    intro p hp
    have contraction := (lip.dist_le_mul p hp c hc).trans (mul_le_mul_of_nonneg_left hp k.coe_nonneg)
    exact (dist_triangle (step p) (step c) c).trans
      ((add_le_add contraction offset).trans_eq (by ring))
  let T (p : B) : B := ⟨step p,maps p.property⟩
  letI : Nonempty B := ⟨⟨c,hc⟩⟩
  letI : CompleteSpace B := (show IsClosed B from isClosed_closedBall).completeSpace_coe
  have ct : ContractingWith k T := ⟨hk,LipschitzWith.of_dist_le_mul
    (fun p q => lip.dist_le_mul p.val p.property q.val q.property)⟩
  have root (p : E) : step p = p ↔ F p = 0 := by simp [step]
  constructor
  · let x := ct.fixedPoint
    refine ⟨x.val,⟨x.property,(root _).mp (congrArg Subtype.val ct.fixedPoint_isFixedPt)⟩,?_⟩
    rintro y ⟨hy,zero⟩
    have fixed : Function.IsFixedPt T ⟨y,hy⟩ := Subtype.ext ((root y).mpr zero)
    exact congrArg Subtype.val (ct.fixedPoint_unique fixed)
  · intro p hp
    have bound (v : E) : (1-(k:ℝ))*‖v‖ ≤ ‖A.toContinuousLinearMap‖*‖J p v‖ := by
      have normV := ((V p).le_opNorm v).trans (mul_le_mul_of_nonneg_right (jac p hp) (norm_nonneg v))
      have split : v = V p v + A (J p v) := by simp [V]
      have tri := norm_add_le (V p v) (A (J p v))
      rw [←split] at tri
      have normA : ‖A (J p v)‖ ≤ ‖A.toContinuousLinearMap‖*‖J p v‖ :=
        A.toContinuousLinearMap.le_opNorm (J p v)
      have estimate := tri.trans (add_le_add normV normA)
      rw [sub_mul,one_mul]
      linarith only [estimate]
    have inj : Function.Injective (J p) := by
      intro x y eqn
      have b := bound (x-y)
      rw [map_sub,eqn,sub_self,norm_zero,mul_zero] at b
      have pos : 0 < 1-(k:ℝ) := sub_pos.mpr (NNReal.coe_lt_coe.mpr hk)
      exact sub_eq_zero.mp (norm_le_zero_iff.mp (nonpos_of_mul_nonpos_right b pos))
    exact ⟨⟨inj,LinearMap.surjective_of_injective (f := (J p).toLinearMap) inj⟩,bound⟩

#check finite_matching_certificate
#print axioms finite_matching_certificate
#check onset_pair_unique
#print axioms onset_pair_unique
#check forFamilyWithBounds_iff_onset_saturation_stability
#print axioms forFamilyWithBounds_iff_onset_saturation_stability

end HopfSpec
