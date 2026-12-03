import TransitionNodes
import HopfSpec.ProfileEnds
import Mathlib.Analysis.ODE.Gronwall

noncomputable section
open Set
namespace HopfSpec.MovingChart

abbrev State6 := Fin 6 → ℝ
def proj (Y : State6) : ProfilePoint := fun i => Y ⟨i.val,by omega⟩
def gap (x : ProfilePoint) := zndTemperature 0+x 1-ignitionTemp
def volume (x : ProfilePoint) := zndVolume 0+x 0
def temp (x : ProfilePoint) := zndTemperature 0+x 1
def lift (x : ProfilePoint) : State6 :=
  ![x 0,x 1,x 2,x 3,(gap x)⁻¹, Real.exp (-leftParam*(gap x)⁻¹)]

def core (x : ProfilePoint) (b : ℝ) : ProfilePoint :=
  let v := volume x
  let e := temp x
  let j := v^2*x 3/diffusivity
  ![gasMomentum v e/diffusivity, v*gasEnergy v e (x 2) (x 3)/diffusivity,j,
    rate leftParam*b*x 2-j]

/-- Six-dimensional polynomial system in the four centered physical coordinates,
    the reciprocal temperature gap and the Arrhenius factor. -/
def field (Y : State6) : State6 :=
  let p := core (proj Y) (Y 5)
  ![p 0,p 1,p 2,p 3,-(Y 4)^2*p 1,leftParam*(Y 5)*(Y 4)^2*p 1]

theorem proj_lift (x : ProfilePoint) : proj (lift x)=x := by
  ext i; fin_cases i <;> rfl

theorem proj_field (Y : State6) : proj (field Y)=core (proj Y) (Y 5) := by
  ext i; fin_cases i <;> rfl

theorem core_physical (x : ProfilePoint) (hv : 0<volume x) (hg : 0<gap x) :
    core x (Real.exp (-leftParam*(gap x)⁻¹))=baseField x := by
  change _ = profileField leftParam (burntPoint+x)
  rw [profileField_eq_components _ (ne_of_gt hv)]
  have h : ignition leftParam (temp x)=Real.exp (-leftParam*(gap x)⁻¹) := by
    unfold ignition
    rw [if_pos (show ignitionTemp<temp x from sub_pos.mp hg)]
    simp [gap,temp,div_eq_mul_inv]
  unfold core
  change _ = ![gasMomentum (volume x) (temp x)/diffusivity,
    volume x * gasEnergy (volume x) (temp x) (0+x 2) (0+x 3)/diffusivity,
    (volume x)^2*(0+x 3)/diffusivity,rate leftParam*ignition leftParam (temp x)*(0+x 2)-
      (volume x)^2*(0+x 3)/diffusivity]
  simp only [zero_add,h]

private theorem gap_deriv {x : ℝ → ProfilePoint} {dg : ProfilePoint} {s : Set ℝ} {t : ℝ}
    (h : HasDerivWithinAt x dg s t) : HasDerivWithinAt (fun z => gap (x z)) (dg 1) s t := by
  exact (((hasDerivWithinAt_pi.mp h 1).const_add (zndTemperature 0)).sub_const ignitionTemp)

theorem lift_solution {x : ℝ → ProfilePoint} {a b : ℝ}
    (hx : solvesOn (fun _ => baseField) x a b)
    (vpos : ∀ t ∈ Icc a b, 0<volume (x t)) (hot : ∀ t ∈ Icc a b, 0<gap (x t)) :
    solvesOn (fun _ => field) (fun t => lift (x t)) a b := by
  intro t ht
  have dx := hx t ht
  let d := gap (x t)
  let g := baseField (x t) 1
  have nz : gap (x t)≠0 := (hot t ht).ne'
  have du : HasDerivWithinAt (fun s => (gap (x s))⁻¹) (-(d⁻¹)^2*g) (Icc a b) t := by
    convert (gap_deriv dx).inv nz using 1
    simp [d,g,div_eq_mul_inv,inv_pow]
    ring
  have db := ((du.const_mul (-leftParam)).exp)
  have projection := core_physical (x t) (vpos t ht) (hot t ht)
  apply hasDerivWithinAt_pi.mpr
  intro i
  fin_cases i
  · change HasDerivWithinAt (fun s => x s 0) (core (proj (lift (x t))) (lift (x t) 5) 0) _ _
    rw [proj_lift]; exact projection ▸ hasDerivWithinAt_pi.mp dx 0
  · change HasDerivWithinAt (fun s => x s 1) (core (proj (lift (x t))) (lift (x t) 5) 1) _ _
    rw [proj_lift]; exact projection ▸ hasDerivWithinAt_pi.mp dx 1
  · change HasDerivWithinAt (fun s => x s 2) (core (proj (lift (x t))) (lift (x t) 5) 2) _ _
    rw [proj_lift]; exact projection ▸ hasDerivWithinAt_pi.mp dx 2
  · change HasDerivWithinAt (fun s => x s 3) (core (proj (lift (x t))) (lift (x t) 5) 3) _ _
    rw [proj_lift]; exact projection ▸ hasDerivWithinAt_pi.mp dx 3
  · change HasDerivWithinAt (fun s => (gap (x s))⁻¹)
      (-(d⁻¹)^2*(core (proj (lift (x t))) (Real.exp (-leftParam*d⁻¹)) 1)) _ _
    rw [proj_lift]; exact projection ▸ du
  · change HasDerivWithinAt (fun s => Real.exp (-leftParam*(gap (x s))⁻¹))
      (leftParam*Real.exp (-leftParam*d⁻¹)*(d⁻¹)^2*(core (proj (lift (x t))) (Real.exp (-leftParam*d⁻¹)) 1)) _ _
    rw [proj_lift,projection]
    convert db using 1; dsimp [g,d]; ring

private theorem scalar_zero {a b : ℝ} {w k : ℝ → ℝ}
    (dw : ∀ t∈Icc a b, HasDerivWithinAt w (k t*w t) (Icc a b) t)
    (kc : ContinuousOn k (Icc a b)) (w0 : w a=0) {t : ℝ} (ht : t∈Icc a b) : w t=0 := by
  obtain ⟨K,hK⟩ := isCompact_Icc.exists_bound_of_continuousOn kc
  have dg s (hs : s∈Ico a b) : ‖k s*w s‖ ≤ K*‖w s‖+0 := by
    rw [norm_mul,add_zero]; exact mul_le_mul_of_nonneg_right (hK s (Ico_subset_Icc_self hs)) (norm_nonneg _)
  have est := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (dw s hs).continuousWithinAt)
    (fun s hs => (dw s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (show ‖w a‖ ≤ 0 by rw [w0,norm_zero]) dg t ht
  simpa only [gronwallBound_ε0_δ0,norm_le_zero_iff] using est

private theorem proj_deriv {Y : ℝ→State6} {a b t : ℝ}
    (hy : solvesOn (fun _ => field) Y a b) (ht : t∈Icc a b) :
    HasDerivWithinAt (fun s=>proj (Y s)) (core (proj (Y t)) (Y t 5)) (Icc a b) t := by
  rw [←proj_field]
  apply hasDerivWithinAt_pi.mpr
  intro i
  exact hasDerivWithinAt_pi.mp (hy t ht) ⟨i.val,by omega⟩

/-- Preservation of both chart constraints and recovery of the physical ODE. -/
theorem project_solution {Y : ℝ→State6} {x₀ : ProfilePoint} {a b : ℝ}
    (hab : a≤b) (hy : solvesOn (fun _=>field) Y a b) (init : Y a=lift x₀)
    (vpos : ∀t∈Icc a b, 0<volume (proj (Y t))) (hot : ∀t∈Icc a b, 0<gap (proj (Y t))) :
    (∀t∈Icc a b, Y t=lift (proj (Y t))) ∧
    solvesOn (fun _=>baseField) (fun t=>proj (Y t)) a b := by
  let d t := gap (proj (Y t))
  let p t := core (proj (Y t)) (Y t 5) 1
  have de t (ht:t∈Icc a b) : HasDerivWithinAt d (p t) (Icc a b) t := gap_deriv (proj_deriv hy ht)
  have ue t (ht:t∈Icc a b) : HasDerivWithinAt (fun s=>Y s 4) (-(Y t 4)^2*p t) (Icc a b) t :=
    hasDerivWithinAt_pi.mp (hy t ht) 4
  have be t (ht:t∈Icc a b) : HasDerivWithinAt (fun s=>Y s 5)
      (leftParam*(Y t 5)*(Y t 4)^2*p t) (Icc a b) t := hasDerivWithinAt_pi.mp (hy t ht) 5
  have yc : ContinuousOn Y (Icc a b) := fun t ht => (hy t ht).continuousWithinAt
  have uc : ContinuousOn (fun t=>Y t 4) (Icc a b) := fun t ht => (ue t ht).continuousWithinAt
  have pc : ContinuousOn p (Icc a b) := by
    have cf : Continuous (fun y:State6=>core (proj y) (y 5) 1) := by
      change Continuous (fun y:State6=>volume (proj y) *
        gasEnergy (volume (proj y)) (temp (proj y)) (proj y 2) (proj y 3)/diffusivity)
      unfold gasEnergy temp volume proj
      fun_prop
    exact cf.comp_continuousOn yc
  have ha : a∈Icc a b := ⟨le_rfl,hab⟩
  have h0 : 0<gap x₀ := by simpa only [init,proj_lift] using hot a ha
  have inv1 t (ht:t∈Icc a b) : d t*Y t 4=1 := by
    apply sub_eq_zero.mp
    apply scalar_zero (w:=fun s=>d s*Y s 4-1) (k:=fun s=>-(Y s 4)*p s) _ (uc.neg.mul pc) _ ht
    · intro s hs
      convert (((de s hs).mul (ue s hs)).sub_const 1) using 1
      ring
    · dsimp only [d]; rw [init,proj_lift]
      change gap x₀*(gap x₀)⁻¹-1=0
      rw [mul_inv_cancel₀ h0.ne',sub_self]
  have inv2 t (ht:t∈Icc a b) : Y t 5*Real.exp (leftParam*Y t 4)=1 := by
    apply sub_eq_zero.mp
    apply scalar_zero (w:=fun s=>Y s 5*Real.exp (leftParam*Y s 4)-1)
      (k:=fun _=>0) _ continuousOn_const _ ht
    · intro s hs
      convert (((be s hs).mul ((ue s hs).const_mul leftParam).exp).sub_const 1) using 1
      ring
    · change Y a 5*Real.exp (leftParam*Y a 4)-1=0
      rw [init]
      change Real.exp (-leftParam*(gap x₀)⁻¹)*Real.exp (leftParam*(gap x₀)⁻¹)-1=0
      rw [←Real.exp_add, neg_mul,neg_add_cancel,Real.exp_zero,sub_self]
  have u t (ht:t∈Icc a b) : Y t 4=(gap (proj (Y t)))⁻¹ := by
    rw [←one_div,eq_div_iff (hot t ht).ne',mul_comm]; exact inv1 t ht
  have f t (ht:t∈Icc a b) : Y t 5=Real.exp (-leftParam*(gap (proj (Y t)))⁻¹) := by
    rw [←u t ht,neg_mul,Real.exp_neg,←one_div,eq_div_iff (Real.exp_pos _).ne']
    exact inv2 t ht
  constructor
  · intro t ht
    ext i
    fin_cases i <;> first | rfl | exact u t ht | exact f t ht
  · intro t ht
    have z := proj_deriv hy ht
    rw [f t ht,core_physical _ (vpos t ht) (hot t ht)] at z
    exact z

#print axioms core_physical
#print axioms lift_solution
#print axioms project_solution
end HopfSpec.MovingChart
