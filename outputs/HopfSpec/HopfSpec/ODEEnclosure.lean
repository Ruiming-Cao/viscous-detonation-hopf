import HopfSpec.TaylorBounds
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.ODE.PicardLindelof

open Set Metric
open scoped NNReal Topology
namespace HopfSpec

/-- All numeric data to be checked on one forward integration step. -/
structure StepBudget where
  width : ℚ
  lip : ℚ
  speed : ℚ
  tube : ℚ
  entry : ℚ
  defect : ℚ
  exitRadius : ℚ
  gain : QInterval
  scale : ℕ
  terms : ℕ

def stepCheck (q : StepBudget) : Bool := decide
  (0 ≤ q.width ∧ 0 ≤ q.lip ∧ 0 ≤ q.speed ∧ 0 ≤ q.entry ∧ 0 ≤ q.defect ∧
   q.entry + q.speed*q.width ≤ q.tube ∧
   (if q.lip = 0 then q.entry + q.defect*q.width ≤ q.exitRadius else
    expCheck (NonemptyInterval.pure (q.lip*q.width)) q.gain q.scale q.terms = true ∧
    q.entry*q.gain.snd + q.defect/q.lip*(q.gain.snd-1) ≤ q.exitRadius))

theorem stepCheck_gronwall {q : StepBudget} (h : stepCheck q = true) {s : ℝ}
    (hs : s ≤ (q.width:ℝ)) :
    gronwallBound q.entry q.lip q.defect s ≤ (q.exitRadius:ℝ) := by
  obtain ⟨_,hL,_,hδ,hε,_,hnum⟩ := of_decide_eq_true h
  have hε' : (0:ℝ) ≤ q.defect := by exact_mod_cast hε
  have hδ' : (0:ℝ) ≤ q.entry := by exact_mod_cast hδ
  by_cases hz : q.lip = 0
  · rw [if_pos hz] at hnum
    rw [hz, Rat.cast_zero, gronwallBound_K0]
    exact (add_le_add_left (mul_le_mul_of_nonneg_left hs hε') _).trans (by exact_mod_cast hnum)
  · rw [if_neg hz] at hnum
    have hL' : (0:ℝ) < q.lip := by exact_mod_cast lt_of_le_of_ne hL (Ne.symm hz)
    have hgain := (expCheck_sound hnum.1 (x := ((q.lip*q.width:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).2
    push_cast at hgain
    have he := (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hs hL'.le)).trans hgain
    rw [gronwallBound_of_K_ne_0 hL'.ne']
    exact (add_le_add (mul_le_mul_of_nonneg_left he hδ')
      (mul_le_mul_of_nonneg_left (sub_le_sub_right he 1) (div_nonneg hε' hL'.le))).trans
      (by exact_mod_cast hnum.2)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def solvesOn (F : ℝ → E → E) (u : ℝ → E) (a b : ℝ) : Prop :=
  ∀ t ∈ Icc a b, HasDerivWithinAt u (F t (u t)) (Icc a b) t

/-- Analytic inputs, all on the prescribed ball about the *approximate* initial
state. No property of an as-yet unconstructed exact trajectory is an input. -/
structure StepData (F : ℝ → E → E) (p dp : ℝ → E) (a b : ℝ) (q : StepBudget) : Prop where
  ordered : a ≤ b
  width_le : b-a ≤ (q.width:ℝ)
  time_cont : ∀ x ∈ closedBall (p a) (q.tube:ℝ), ContinuousOn (fun t => F t x) (Icc a b)
  lipschitz : ∀ t ∈ Icc a b, LipschitzOnWith (Real.toNNReal q.lip) (F t) (closedBall (p a) q.tube)
  speed_le : ∀ t ∈ Icc a b, ∀ x ∈ closedBall (p a) (q.tube:ℝ), ‖F t x‖ ≤ (q.speed:ℝ)
  derivative : ∀ t ∈ Icc a b, HasDerivWithinAt p (dp t) (Icc a b) t
  path_mem : ∀ t ∈ Icc a b, p t ∈ closedBall (p a) (q.tube:ℝ)
  residual : ∀ t ∈ Ico a b, dist (dp t) (F t (p t)) ≤ (q.defect:ℝ)

theorem tubeLipschitz_of_jacobian {f : E → E} {c : E} {R K : ℝ}
    {J : E → E →L[ℝ] E} (hd : ∀ x ∈ closedBall c R,
      HasFDerivWithinAt f (J x) (closedBall c R) x)
    (hJ : ∀ x ∈ closedBall c R, ‖J x‖ ≤ K) :
    LipschitzOnWith (Real.toNNReal K) f (closedBall c R) := by
  apply (convex_closedBall c R).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le hd
  intro x hx
  exact (NNReal.coe_le_coe).mp ((hJ x hx).trans (Real.le_coe_toNNReal _))

/-- A uniform defect bound from a sampled defect and a derivative bound
on the *whole* step. Applies to the actual curve r(t) = p'(t) - F(t,p(t)). -/
theorem defectBound_of_derivative {r dr : ℝ → E} {a b M h d ε : ℝ}
    (hab : a ≤ b) (hwidth : b-a ≤ h) (hM : 0 ≤ M) (h₀ : ‖r a‖ ≤ d)
    (hd : ∀ t ∈ Icc a b, HasDerivWithinAt r (dr t) (Icc a b) t)
    (hder : ∀ t ∈ Icc a b, ‖dr t‖ ≤ M) (hbudget : d+M*h ≤ ε) :
    ∀ t ∈ Icc a b, ‖r t‖ ≤ ε := by
  intro t ht
  have he := (convex_Icc a b).norm_image_sub_le_of_norm_hasDerivWithin_le hd hder
    (left_mem_Icc.mpr hab) ht
  rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr ht.1)] at he
  have hw := mul_le_mul_of_nonneg_left ((sub_le_sub_right ht.2 a).trans hwidth) hM
  have ht' : ‖r t‖ ≤ ‖r t-r a‖+‖r a‖ := by simpa using norm_add_le (r t-r a) (r a)
  linarith only [ht', he, hw, h₀, hbudget]

/-- Retain the invariant-ball conclusion of the very same Picard fixed point
used in mathlib's existence theorem. -/
theorem picard_in_ball [CompleteSpace E] (v : PicardLindelof E) :
    ∃ u : ℝ → E, u v.t₀ = v.x₀ ∧
      solvesOn v.toFun u v.tMin v.tMax ∧ ∀ t ∈ Icc v.tMin v.tMax, u t ∈ closedBall v.x₀ v.R := by
  obtain ⟨f,hf⟩ := v.exists_fixed
  refine ⟨f ∘ v.proj, ?_, ?_, fun t _ => f.mem_closedBall (v.proj t)⟩
  · simp only [Function.comp_apply, v.proj_coe, f.map_t₀]
  · intro t ht
    lift t to Icc v.tMin v.tMax using ht
    simpa only [hf, Function.comp_apply, v.proj_coe] using f.hasDerivWithinAt_next t

theorem certifiedStep_exists [CompleteSpace E] {F : ℝ → E → E} {p dp : ℝ → E}
    {a b : ℝ} {q : StepBudget} (hc : stepCheck q = true) (hd : StepData F p dp a b q)
    {x₀ : E} (hin : dist x₀ (p a) ≤ (q.entry:ℝ)) :
    ∃ u, u a = x₀ ∧ solvesOn F u a b ∧ ∀ t ∈ Icc a b, dist (u t) (p t) ≤ (q.exitRadius:ℝ) := by
  obtain ⟨hw,hL,hB,_,_,htube,_⟩ := of_decide_eq_true hc
  have hL' : (0:ℝ) ≤ q.lip := by exact_mod_cast hL
  have hB' : (0:ℝ) ≤ q.speed := by exact_mod_cast hB
  have hroom : (q.speed:ℝ)*(q.width:ℝ) ≤ (q.tube:ℝ)-(q.entry:ℝ) := by
    have : (q.entry:ℝ)+(q.speed:ℝ)*(q.width:ℝ) ≤ (q.tube:ℝ) := by exact_mod_cast htube
    linarith
  have hR : 0 ≤ (q.tube:ℝ)-(q.entry:ℝ) := (mul_nonneg hB' (by exact_mod_cast hw)).trans hroom
  have subball : closedBall x₀ ((q.tube:ℝ)-(q.entry:ℝ)) ⊆ closedBall (p a) (q.tube:ℝ) := by
    intro x hx
    exact (dist_triangle x x₀ (p a)).trans (by linarith [mem_closedBall.mp hx])
  let v : PicardLindelof E := {
    toFun := F, tMin := a, tMax := b, t₀ := ⟨a,le_rfl,hd.ordered⟩, x₀ := x₀,
    C := ⟨q.speed,hB'⟩, R := ⟨(q.tube:ℝ)-(q.entry:ℝ),hR⟩, L := Real.toNNReal q.lip,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,hd.ordered⟩, hR := hR,
      lipschitz := fun t ht => (hd.lipschitz t ht).mono subball,
      cont := fun x hx => hd.time_cont x (subball hx),
      norm_le := fun t ht x hx => hd.speed_le t ht x (subball hx),
      C_mul_le_R := by
        simp only [sub_self,max_eq_left (sub_nonneg.mpr hd.ordered)]
        exact (mul_le_mul_of_nonneg_left hd.width_le hB').trans hroom } }
  obtain ⟨u,hu₀,hu,hum⟩ := picard_in_ball v
  change u a = x₀ at hu₀
  change solvesOn F u a b at hu
  refine ⟨u,hu₀,hu,?_⟩
  intro t ht
  have hgr := dist_le_of_approx_trajectories_ODE_of_mem
    (fun s hs => hd.lipschitz s (Ico_subset_Icc_self hs))
    (fun s hs => (hu s hs).continuousWithinAt)
    (fun s hs => (hu s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (εf := 0) (fun _ _ => (dist_self _).le) (fun s hs => subball (hum s (Ico_subset_Icc_self hs)))
    (fun s hs => (hd.derivative s hs).continuousWithinAt)
    (fun s hs => (hd.derivative s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    hd.residual (fun s hs => hd.path_mem s (Ico_subset_Icc_self hs)) (hu₀ ▸ hin) t ht
  rw [zero_add,Real.coe_toNNReal _ hL'] at hgr
  exact hgr.trans (stepCheck_gronwall hc ((sub_le_sub_right ht.2 a).trans hd.width_le))

end HopfSpec
