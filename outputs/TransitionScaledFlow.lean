import TransitionScaledVariation

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec.TransitionQuarter
open LeftArc
open private R regular in exists_wide_flow

def quarterEntry : ℝ := 2/10^6
private def F (x : ProfilePoint) := (1/4:ℝ) • baseField x

structure QuarterFlow (U : NodeEvolution) : Prop where
  initial : ∀ x, U 0 x=x
  trajectory : ∀ x, ‖x‖ ≤ quarterEntry → solvesOn (fun _ => baseField) (fun s => U s x) 0 (1/4)
  growth : ∀ x, ‖x‖ ≤ quarterEntry → ∀ t ∈ quarter, ‖U t x‖ ≤ 71*‖x‖
  comparison : ∀ t ∈ quarter, ∀ x y, ‖U t x-U t y‖ ≤ 71*‖x-y‖
  variation : ∀ x, ‖x‖ ≤ quarterEntry → ∃ V : ℝ → StateOperator,
    V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
    (∀ t ∈ quarter, HasFDerivAt (U t) (V t) x ∧ ‖V t‖ ≤ 71) ∧
    ∀ h, solvesOn (fun t v => fderiv ℝ baseField (U t x) v) (fun t => V t h) 0 (1/4)

private theorem times {t : ℝ} (ht : t ∈ quarter) : 4*t ∈ unitSegment := by
  constructor <;> linarith only [ht.1,ht.2]

private theorem rescale {u du : ℝ → ProfilePoint}
    (hd : ∀ s ∈ unitSegment, HasDerivWithinAt u ((1/4:ℝ) • du s) unitSegment s)
    {t : ℝ} (ht : t ∈ quarter) :
    HasDerivWithinAt (fun s => u (4*s)) (du (4*t)) quarter t := by
  have d := (hd _ (times ht)).scomp t ((hasDerivAt_id t).const_mul 4).hasDerivWithinAt
    (fun _ h => times h)
  simpa only [Function.comp_def,id_eq,mul_one,smul_smul,show (4:ℝ)*(1/4)=1 by norm_num,one_smul] using d

private theorem gain {t : ℝ} (ht : t∈unitSegment) : Real.exp ((17/4)*t) ≤ 71 :=
  (Real.exp_le_exp.mpr (by linarith only [ht.2] : (17/4)*t≤17/4)).trans
    (expCheck_sound (I:=NonemptyInterval.pure (17/4)) (J:=⟨(0,71),by decide⟩)
      (m:=8) (n:=12) (by decide +kernel) (x:=(17/4:ℝ)) ⟨by norm_num,by norm_num⟩).2

theorem exists_quarter_flow : ∃ U : NodeEvolution, QuarterFlow U := by
  obtain ⟨bd,H,jac⟩ := regular
  have df x (hx : x ∈ closedBall (0:ProfilePoint) R) : DifferentiableAt ℝ F x :=
    (bd x hx).1.const_smul _
  have eqn x (hx : x ∈ closedBall (0:ProfilePoint) R) :
      fderiv ℝ F x = (1/4:ℝ) • fderiv ℝ baseField x := fderiv_const_smul (bd x hx).1 _
  have db x (hx : x ∈ closedBall (0:ProfilePoint) R) : ‖fderiv ℝ F x‖ ≤ (17/4:ℝ) := by
    rw [eqn _ hx]
    apply (ContinuousLinearMap.opNorm_smul_le ..).trans
    rw [Real.norm_eq_abs,abs_of_pos (by norm_num : (0:ℝ)<1/4)]
    linarith only [(bd x hx).2]
  have fl : LipschitzOnWith (17/4) F (closedBall (0:ProfilePoint) R) :=
    (convex_closedBall ..).lipschitzOnWith_of_nnnorm_fderiv_le df
      (fun x hx => NNReal.coe_le_coe.mp (by simpa using db x hx))
  have fj : LipschitzOnWith H (fderiv ℝ F) (closedBall 0 R) := by
    apply LipschitzOnWith.of_dist_le_mul
    intro x hx y hy
    have subeq : (1/4:ℝ) • fderiv ℝ baseField x - (1/4:ℝ) • fderiv ℝ baseField y =
        (1/4:ℝ) • (fderiv ℝ baseField x - fderiv ℝ baseField y) := by
      ext h j
      simp [mul_sub]
    rw [dist_eq_norm,eqn x hx,eqn y hy,subeq]
    apply (ContinuousLinearMap.opNorm_smul_le ..).trans
    rw [Real.norm_eq_abs,abs_of_pos (by norm_num : (0:ℝ)<1/4)]
    have e := jac.dist_le_mul x hx y hy
    rw [dist_eq_norm] at e
    exact (mul_le_of_le_one_left (norm_nonneg _) (by norm_num)).trans e
  obtain ⟨W,init,pair,size,sol⟩ := unit_flow (F := fun _ => F) (K := 17/4) (by norm_num [R] : 0 ≤ R)
    (fun _ _ => fl) (fun _ _ => continuousOn_const) (fun _ _ => by simp [F,baseField_zero])
  have size' t (ht : t∈unitSegment) x : ‖W t x‖ ≤ 71*‖x‖ :=
    (size t ht x).trans (mul_le_mul_of_nonneg_right (by simpa using gain ht) (norm_nonneg _))
  have pair' t (ht : t∈unitSegment) x y : ‖W t x-W t y‖ ≤ 71*‖x-y‖ :=
    (pair t ht x y).trans (mul_le_mul_of_nonneg_right (by simpa using gain ht) (norm_nonneg _))
  have g1 : Real.exp ((17/4:ℝ≥0):ℝ) ≤ 71 := by
    simpa using gain (show (1:ℝ)∈unitSegment from ⟨zero_le_one,le_rfl⟩)
  have sol' x (hx : 71*‖x‖ ≤ R) := sol x ((mul_le_mul_of_nonneg_right g1 (norm_nonneg _)).trans hx)
  have small {x : ProfilePoint} (hx : ‖x‖ ≤ quarterEntry) : 71*‖x‖ < R :=
    (mul_le_mul_of_nonneg_left hx (by norm_num : (0:ℝ)≤71)).trans_lt (by norm_num [R,quarterEntry])
  refine ⟨fun t x => W (4*t) x,fun x => by simpa using init x,?_,
    fun x _ t ht => size' _ (times ht) x,fun _ ht => pair' _ (times ht),?_⟩
  · intro x hx t ht
    exact rescale (sol' x (small hx).le) ht
  · intro x hx
    obtain ⟨V,v0,vd,veq⟩ := scaled_differential (K:=17/4) init pair' size' sol' df
      (fun x hx => by simpa using db x hx) fj (by norm_num) (small hx)
    refine ⟨fun t => V (4*t),by simpa using v0,fun t ht =>
      ⟨(vd _ (times ht)).1,(vd _ (times ht)).2.trans (by simpa using gain (times ht))⟩,?_⟩
    intro h t ht
    apply rescale (u := fun s => V s h) (du := fun s => fderiv ℝ baseField (W s x) (V s h)) _ ht
    intro s hs
    have e := veq h s hs
    dsimp only at e
    rw [eqn _ (mem_closedBall_zero_iff.mpr ((size' _ hs x).trans (small hx).le))] at e
    exact e

#print axioms exists_quarter_flow
end HopfSpec.TransitionQuarter
