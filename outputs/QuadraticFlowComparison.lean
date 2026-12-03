import TransitionPhysicalBatch

noncomputable section
namespace HopfSpec.QuadraticFlow
open LeftArc TransitionQuarter TransitionNodes
open LeftArcNodes (dyadicMatrix)
open private center_data box_entry in HopfSpec.TransitionQuarter.actual_segments

/-- Comparison of two forced trajectories with their common linear part removed. -/
theorem forced_error {u du v dv : ℝ → ProfilePoint} {ε : ℝ} (he : 0 ≤ ε)
    (hu : ∀ s ∈ quarter, HasDerivWithinAt u (du s) quarter s)
    (hv : ∀ s ∈ quarter, HasDerivWithinAt v (dv s) quarter s) (h0 : u 0 = v 0)
    (res : ∀ s ∈ quarter, ‖(du s-dv s)-baseMatrix (u s-v s)‖ ≤ ε)
    {t : ℝ} (ht : t ∈ quarter) : ‖u t-v t‖ ≤ 4*ε := by
  have zeroSol : solvesOn (fun _ => baseMatrix) (fun _ => (0 : ProfilePoint)) 0 1 := by
    intro s _
    simpa using (hasDerivWithinAt_const s (Set.Icc (0:ℝ) 1) (0 : ProfilePoint))
  simpa only [sub_zero] using compare_linear he
    (fun s hs => (hu s hs).sub (hv s hs)) zeroSol (by simp [h0]) res ht

/-- The small homological residual is a quadratic error; the Taylor and
    trajectory-substitution errors are cubic in the entry norm. -/
theorem orbit_comparison (Q P D : ProfilePoint → ProfilePoint)
    (field : ∀ x : ProfilePoint, ‖x‖ ≤ 1/100 →
      ‖baseField x-baseMatrix x-Q x‖ ≤ 300*‖x‖^3)
    (qlip : ∀ x y : ProfilePoint, ‖Q x-Q y‖ ≤ 64*(‖x‖+‖y‖)*‖x-y‖)
    (chain : ∀ (z : ℝ → ProfilePoint) (s : ℝ), HasDerivWithinAt z (baseMatrix (z s)) quarter s →
      HasDerivWithinAt (fun t => P (z t)) (D (z s)) quarter s)
    (homological : ∀ z : ProfilePoint, ‖D z-baseMatrix (P z)-Q z‖ ≤ (1/10000)*‖z‖^2)
    {U : NodeEvolution} (flow : QuarterFlow U) (n : Fin 325) (hn : n.val < 146)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    {t : ℝ} (ht : t∈quarter) :
    let c := center n
    ‖U t c-(L t c+P (L t c)-L t (P c))‖ ≤ (6/10000)*‖c‖^2+40000*‖c‖^3 := by
  let c := center n
  let r := ‖c‖
  let u := fun s => U s c
  let z := fun (s : ℝ) => L s c
  let p := fun (s : ℝ) => L s (P c)
  have hr : 0 ≤ r := norm_nonneg c
  have small : r ≤ 1/10^6 := (box_entry n hn).1
  have adm : ‖c‖ ≤ quarterEntry := small.trans (by norm_num [quarterEntry])
  have bounds s (hs : s∈quarter) :
      ‖u s‖ ≤ (23/20)*r ∧ ‖u s-z s‖ ≤ 48*r^2 ∧ ‖z s‖ ≤ (29/25)*r := by
    obtain ⟨a,b⟩ := center_data flow n hn l0 leq hs
    change ‖u s‖ ≤ (23/20)*r at a
    change ‖u s-z s‖ ≤ 48*r^2 at b
    refine ⟨a,b,?_⟩
    have triangle := norm_le_norm_add_norm_sub (u s) (z s)
    nlinarith only [triangle,a,b,mul_le_mul_of_nonneg_right small hr,hr]
  have zd s (hs : s∈quarter) : HasDerivWithinAt z (baseMatrix (z s)) quarter s :=
    (leq c s (quarter_subset hs)).mono quarter_subset
  have pd s (hs : s∈quarter) : HasDerivWithinAt p (baseMatrix (p s)) quarter s :=
    (leq (P c) s (quarter_subset hs)).mono quarter_subset
  let v := fun s => z s + P (z s) - p s
  let dv := fun s => baseMatrix (z s) + D (z s) - baseMatrix (p s)
  have vd s (hs : s∈quarter) : HasDerivWithinAt v (dv s) quarter s :=
    ((zd s hs).add (chain z s (zd s hs))).sub (pd s hs)
  have h0 : u 0=v 0 := by simp [u,v,z,p,l0,flow.initial]
  have res s (hs : s∈quarter) :
      ‖(baseField (u s)-dv s)-baseMatrix (u s-v s)‖ ≤ (15/100000)*r^2+10000*r^3 := by
    obtain ⟨a,b,d⟩ := bounds s hs
    have eqn : (baseField (u s)-dv s)-baseMatrix (u s-v s) =
        ((baseField (u s)-baseMatrix (u s)-Q (u s))+(Q (u s)-Q (z s))) -
          (D (z s)-baseMatrix (P (z s))-Q (z s)) := by
      simp only [v,dv,map_add,map_sub]
      abel
    rw [eqn]
    apply ((norm_sub_le _ _).trans (add_le_add_right (norm_add_le _ _) _)).trans
    have fc := field (u s) (by linarith only [a,small])
    have qc := qlip (u s) (z s)
    have hc := homological (z s)
    have a3 := pow_le_pow_left₀ (norm_nonneg _) a 3
    have d2 := pow_le_pow_left₀ (norm_nonneg _) d 2
    have cross := mul_le_mul (add_le_add a d) b (norm_nonneg _) (by positivity)
    nlinarith only [fc,qc,hc,a3,d2,cross,sq_nonneg r,pow_nonneg hr 3]
  have result := forced_error (by positivity : 0 ≤ (15/100000)*r^2+10000*r^3)
    (fun s hs => flow.trajectory c adm s hs) vd h0 res ht
  exact result.trans_eq (by ring)

#print axioms forced_error
#print axioms orbit_comparison
end HopfSpec.QuadraticFlow
