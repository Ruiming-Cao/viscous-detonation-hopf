import Round2vColdDerivative

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes MixedReport

/-- Redistribute a chemical perturbation between its two conserved components. -/
def mode : ProfilePoint := ![0,0,1,-1]
private def chem : ProfilePoint →L[ℝ] ℝ := ContinuousLinearMap.proj 3
private def shear (a : ℝ) : ProfilePoint →L[ℝ] ProfilePoint :=
  ContinuousLinearMap.id ℝ _ + a • chem.smulRight mode
private theorem shear_apply (a : ℝ) (x : ProfilePoint) :
    shear a x = x + a • ((x 3) • mode) := rfl

private theorem cold_eval {x : ProfilePoint} (hv : 0 < (burntPoint+x) 0)
    (he : (burntPoint+x) 1 ≤ ignitionTemp) : baseField x = polynomial x := by
  rw [baseField,profileField_eq_components leftParam hv.ne']
  have ig : ignition leftParam ((burntPoint+x) 1) = 0 := if_neg (not_lt.mpr he)
  rw [ig]
  simp only [polynomial,mul_zero,zero_mul,zero_sub]

private theorem poly_symmetry (a : ℝ) (x : ProfilePoint) :
    polynomial (shear a x) = shear a (polynomial x) := by
  ext k; fin_cases k <;>
    simp [polynomial,shear_apply,mode,burntPoint,gasEnergy,gasMomentum,Matrix.vecHead,Matrix.vecTail] <;> ring

theorem trajectory_shear (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t ∈ Icc 0 (1/4)) (a : ℝ) :
    trajectory t (shear a x) = shear a (trajectory t x) := by
  let u s := trajectory s x
  obtain ⟨ini,du,vol⟩ := last_four_valid (arc i) hx
  apply trajectory_of_solution (u:=fun s => shear a (u s)) _ ht
  refine ⟨congrArg (shear a) ini,?_,?_⟩
  · intro s hs
    have der := (shear a).hasFDerivAt.comp_hasDerivWithinAt s (du s hs)
    have v : 0 < (burntPoint+u s) 0 := vol s hs
    have e : (burntPoint+u s) 1 ≤ ignitionTemp := by
      exact (last_two_cold i hx hs).1.trans (by linarith)
    have vs : 0 < (burntPoint + shear a (u s)) 0 := by simpa [shear_apply,mode] using v
    have es : (burntPoint + shear a (u s)) 1 ≤ ignitionTemp := by simpa [shear_apply,mode] using e
    change HasDerivWithinAt _ (baseField (shear a (u s))) _ _
    rw [cold_eval vs es,poly_symmetry,←cold_eval v e]
    exact der
  · intro s hs
    have v : 0 < (burntPoint+u s) 0 := vol s hs
    change 0 < (burntPoint + shear a (u s)) 0
    simpa [shear_apply,mode] using v

private theorem shear_deriv (x : ProfilePoint) :
    HasDerivAt (fun a => shear a x) ((x 3) • mode) 0 := by
  simpa [shear_apply] using (((hasDerivAt_id (0:ℝ)).smul_const ((x 3) • mode)).const_add x)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 20000000 in
private theorem j_lower (i : Fin 2) : 0 < raw (tailNode (arc i)) 3 - radius (tailNode (arc i)) := by
  revert i; decide +kernel

/-- One full input direction has an explicit endpoint response on both closed boxes. -/
theorem tangent_mode (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t ∈ Icc 0 (1/4)) :
    fderiv ℝ (trajectory t) x mode = ((trajectory t x 3)/(x 3)) • mode := by
  have hh : |x 3-(raw (tailNode (arc i)) 3 : ℝ)| ≤ _ := (norm_le_pi_norm (x-center _) 3).trans hx
  have pos : 0 < ((raw (tailNode (arc i)) 3 - radius (tailNode (arc i)) : ℚ) : ℝ) :=
    Rat.cast_pos.mpr (j_lower i)
  push_cast at pos
  have x3 : x 3 ≠ 0 := ne_of_gt (by linarith only [(abs_le.mp hh).1,pos])
  obtain ⟨V,_,dv,_⟩ := (last_four_regular (arc i) hx).2
  have d := dv t ht
  have da : HasDerivAt (fun a => trajectory t (shear a x)) (V t ((x 3) • mode)) 0 := by
    have h0 : shear 0 x=x := by simp [shear_apply]
    have ds : HasFDerivAt (trajectory t) (V t) (shear 0 x) := by rw [h0]; exact d
    exact ds.comp_hasDerivAt 0 (shear_deriv x)
  have eqn : (fun a => trajectory t (shear a x)) = (fun a => shear a (trajectory t x)) :=
    funext (trajectory_shear i hx ht)
  rw [eqn] at da
  have eqm := da.unique (shear_deriv (trajectory t x))
  rw [d.fderiv]
  have a := congrArg (fun v : ProfilePoint => (x 3)⁻¹ • v) eqm
  simpa [map_smul,smul_smul,x3,div_eq_inv_mul] using a

theorem endpoint_column_difference (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ)) :
    let φ := physicalEndpoints (fourArc (arc i))
    let L := fderiv ℝ φ x
    L (PhysicalMatching.axis 2) - L (PhysicalMatching.axis 3) = (φ x 3 / x 3) • mode := by
  have h : ¬(fourArc (arc i)).val < 672 := by change ¬672+_ < 672; omega
  have m : PhysicalMatching.axis 2 - PhysicalMatching.axis 3 = mode := by
    have b : PhysicalMatching.axis 2 = ![(0:ℝ),0,1,0] := by ext k; fin_cases k <;> rfl
    have c : PhysicalMatching.axis 3 = ![(0:ℝ),0,0,1] := by ext k; fin_cases k <;> rfl
    rw [b,c]; ext k; fin_cases k <;> norm_num [mode]
  simpa only [physicalEndpoints,if_neg h,←map_sub,m] using
    tangent_mode i hx (t:=1/4) (right_mem_Icc.mpr (by norm_num))

#print axioms tangent_mode
#print axioms endpoint_column_difference
end HopfSpec.VolumeFlow.Cold
