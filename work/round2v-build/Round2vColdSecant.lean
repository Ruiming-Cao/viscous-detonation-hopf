import Round2vColdVariation

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes
open MixedReport (physicalEndpoints fourArc four_endpoint_column)
open PhysicalMatching (axis)

private theorem encoded_le (h : ProfilePoint) : ‖E h‖≤2*‖h‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro k
  have H (j : Fin 4) := norm_le_pi_norm h j
  rw [E_apply]
  fin_cases k
  · exact (H 0).trans (by linarith [norm_nonneg h])
  · exact (H 1).trans (by linarith [norm_nonneg h])
  · exact (norm_add_le _ _).trans (by linarith only [H 2,H 3])
  · exact (H 3).trans (by linarith [norm_nonneg h])

private theorem decoded_le (h : ProfilePoint) : ‖h‖≤2*‖E h‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro k
  have H (j : Fin 4) := norm_le_pi_norm (E h) j
  have h0 : ‖h 0‖≤‖E h‖ := by simpa only [E_apply] using H 0
  have h1 : ‖h 1‖≤‖E h‖ := by simpa only [E_apply] using H 1
  have h2 : ‖h 2+h 3‖≤‖E h‖ := by simpa only [E_apply] using H 2
  have h3 : ‖h 3‖≤‖E h‖ := by simpa only [E_apply] using H 3
  have b : ‖E h‖ ≤ 2*‖E h‖ := by linarith [norm_nonneg (E h)]
  fin_cases k
  · exact h0.trans b
  · exact h1.trans b
  · have q:=norm_sub_le (h 2+h 3) (h 3)
    rw [add_sub_cancel_right] at q
    exact q.trans (by linarith only [h2,h3])
  · exact h3.trans b

private theorem axis_le (l : Fin 4) : ‖axis l‖≤1 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
  intro k; by_cases q:l=k <;> simp [axis,q]

private theorem encoded_axis (l : Fin 4) : ‖E (axis l)‖≤1 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
  intro k
  rw [E_apply]
  have three : (3:Fin 4).val=3 := rfl
  fin_cases k <;> fin_cases l <;> norm_num [axis,Fin.ext_iff,three]

theorem physical_axis_lip (i : Fin 2) (l : Fin 4) {x y : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    (hy : ‖y-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ)) :
    ‖fderiv ℝ (physicalEndpoints (fourArc (arc i))) x (axis l)-
      fderiv ℝ (physicalEndpoints (fourArc (arc i))) y (axis l)‖≤100*‖x-y‖ := by
  simp only [four_endpoint_column]
  apply (decoded_le _).trans
  rw [map_sub]
  have enc : encode x-encode y=E (x-y) := by
    rw [E_apply]; funext k; fin_cases k <;> simp [encode]
    ring
  have v:=tangent_difference i hx hy (axis l) (right_mem_Icc.mpr (by norm_num : (0:ℝ)≤1/4))
  rw [enc] at v
  have nv:=mul_le_mul (mul_le_mul_of_nonneg_left (encoded_le (x-y)) (by norm_num : (0:ℝ)≤100*(1/4)))
      (encoded_axis l) (norm_nonneg _) (by positivity)
  change 2*‖tangent x (axis l) (1/4)-tangent y (axis l) (1/4)‖≤_
  linarith only [v.trans nv]

def endpointSecant (i : Fin 2) (l : Fin 4) (d : ℝ) : ProfilePoint :=
  let c:=center (tailNode (arc i))
  let φ:=physicalEndpoints (fourArc (arc i))
  d⁻¹ • (φ (c+d • axis l)-φ c)

theorem axis_secant_error (i : Fin 2) (l : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    {d : ℝ} (hd : 0<d) (hr : d≤(radius (tailNode (arc i)):ℝ)) :
    ‖fderiv ℝ (physicalEndpoints (fourArc (arc i))) x (axis l)-endpointSecant i l d‖
      ≤100*(d+(radius (tailNode (arc i)):ℝ)) := by
  let c:=center (tailNode (arc i))
  let R:ℝ:=radius (tailNode (arc i))
  let φ:=physicalEndpoints (fourArc (arc i))
  let u (t : ℝ) := c+t • axis l
  let D:=fderiv ℝ φ x (axis l)
  let g (t : ℝ) := φ (u t)-t • D
  have near (t : ℝ) (ht : t∈Icc 0 d) : ‖u t-c‖≤d := by
    rw [show u t-c=t • axis l by simp [u],norm_smul,Real.norm_eq_abs,abs_of_nonneg ht.1]
    exact (mul_le_mul_of_nonneg_left (axis_le l) ht.1).trans (by simpa using ht.2)
  have dif (t : ℝ) (ht : t∈Icc 0 d) : HasDerivWithinAt g
      (fderiv ℝ φ (u t) (axis l)-D) (Icc 0 d) t := by
    obtain ⟨V,_,der,_⟩ := (last_four_regular (arc i) ((near t ht).trans hr)).2
    have time := der (1/4) (right_mem_Icc.mpr (by norm_num))
    have ff : φ=trajectory (1/4) := by
      have n : ¬(fourArc (arc i)).val<672 := by change ¬672+(arc i).val<672; omega
      simp only [φ,physicalEndpoints,if_neg n]
    have dv : HasFDerivAt φ (fderiv ℝ φ (u t)) (u t) := by
      rw [ff,time.fderiv]; exact time
    have du : HasDerivAt u (axis l) t := by
      simpa only [u,one_smul,id_eq] using ((hasDerivAt_id t).smul_const (axis l)).const_add c
    simpa only [g,Function.comp_def,one_smul,id_eq] using
      ((dv.comp_hasDerivAt t du).sub ((hasDerivAt_id t).smul_const D)).hasDerivWithinAt (s:=Icc 0 d)
  have bd (t : ℝ) (ht : t∈Icc 0 d) : ‖fderiv ℝ φ (u t) (axis l)-D‖≤100*(d+R) := by
    apply (physical_axis_lip i l ((near t ht).trans hr) hx).trans
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    have tr:=dist_triangle (u t) c x
    rw [dist_comm c x] at tr
    simp only [dist_eq_norm] at tr
    exact tr.trans (add_le_add (near t ht) hx)
  have b:=(convex_Icc (0:ℝ) d).norm_image_sub_le_of_norm_hasDerivWithin_le dif bd
    (left_mem_Icc.mpr hd.le) (right_mem_Icc.mpr hd.le)
  have lin : (g d-g 0)=(φ (c+d • axis l)-φ c)-d • D := by simp only [g,u,zero_smul,add_zero,sub_zero]; abel
  rw [lin] at b
  simp only [sub_zero,Real.norm_eq_abs,abs_of_pos hd] at b
  change ‖D-d⁻¹ • (φ (c+d • axis l)-φ c)‖≤_
  rw [norm_sub_rev]
  have e : d⁻¹ • (φ (c+d • axis l)-φ c)-D=d⁻¹ • ((φ (c+d • axis l)-φ c)-d • D) := by
    simp only [smul_sub,smul_smul,inv_mul_cancel₀ hd.ne',one_smul]
  rw [e,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hd)]
  calc _ ≤ d⁻¹*(100*(d+R)*d) := mul_le_mul_of_nonneg_left b (inv_nonneg.mpr hd.le)
       _ = _ := by field_simp [R]

#print axioms physical_axis_lip
#print axioms axis_secant_error
end HopfSpec.VolumeFlow.Cold
