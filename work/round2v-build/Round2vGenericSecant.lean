import Round2vColdSecant

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes
open MixedReport (physicalEndpoints fourArc)
open PhysicalMatching (axis)
open private axis_le from Round2vColdSecant

def axisSecant (i : Fin 4) (l : Fin 4) (d : ℝ) : ProfilePoint :=
  let c:=center (tailNode i)
  let φ:=physicalEndpoints (fourArc i)
  d⁻¹ • (φ (c+d • axis l)-φ c)

theorem endpoint_axis_secant (i : Fin 4) (l : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    {K : ℝ} (hk : 0≤K)
    (lip : ∀ u v : ProfilePoint,
      ‖u-center (tailNode i)‖≤(radius (tailNode i):ℝ) →
      ‖v-center (tailNode i)‖≤(radius (tailNode i):ℝ) →
      ‖fderiv ℝ (physicalEndpoints (fourArc i)) u (axis l)-
        fderiv ℝ (physicalEndpoints (fourArc i)) v (axis l)‖≤K*‖u-v‖)
    {d : ℝ} (hd : 0<d) (hr : d≤(radius (tailNode i):ℝ)) :
    ‖fderiv ℝ (physicalEndpoints (fourArc i)) x (axis l)-axisSecant i l d‖
      ≤K*(d+(radius (tailNode i):ℝ)) := by
  let c:=center (tailNode i)
  let R:ℝ:=radius (tailNode i)
  let φ:=physicalEndpoints (fourArc i)
  let u (t : ℝ) := c+t • axis l
  let D:=fderiv ℝ φ x (axis l)
  let g (t : ℝ) := φ (u t)-t • D
  have near (t : ℝ) (ht : t∈Icc 0 d) : ‖u t-c‖≤d := by
    rw [show u t-c=t • axis l by simp [u],norm_smul,Real.norm_eq_abs,abs_of_nonneg ht.1]
    exact (mul_le_mul_of_nonneg_left (axis_le l) ht.1).trans (by simpa using ht.2)
  have dif (t : ℝ) (ht : t∈Icc 0 d) : HasDerivWithinAt g
      (fderiv ℝ φ (u t) (axis l)-D) (Icc 0 d) t := by
    obtain ⟨V,_,der,_⟩ := (last_four_regular i ((near t ht).trans hr)).2
    have time := der (1/4) (right_mem_Icc.mpr (by norm_num))
    have ff : φ=trajectory (1/4) := by
      have n : ¬(fourArc i).val<672 := by change ¬672+i.val<672; omega
      simp only [φ,physicalEndpoints,if_neg n]
    have dv : HasFDerivAt φ (fderiv ℝ φ (u t)) (u t) := by
      rw [ff,time.fderiv]; exact time
    have du : HasDerivAt u (axis l) t := by
      simpa only [u,one_smul,id_eq] using ((hasDerivAt_id t).smul_const (axis l)).const_add c
    simpa only [g,Function.comp_def,one_smul,id_eq] using
      ((dv.comp_hasDerivAt t du).sub ((hasDerivAt_id t).smul_const D)).hasDerivWithinAt (s:=Icc 0 d)
  have bd (t : ℝ) (ht : t∈Icc 0 d) : ‖fderiv ℝ φ (u t) (axis l)-D‖≤K*(d+R) := by
    apply (lip (u t) x ((near t ht).trans hr) hx).trans
    apply mul_le_mul_of_nonneg_left _ hk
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
  calc _ ≤ d⁻¹*(K*(d+R)*d) := mul_le_mul_of_nonneg_left b (inv_nonneg.mpr hd.le)
       _ = _ := by field_simp [R]

#print axioms endpoint_axis_secant
end HopfSpec.VolumeFlow
