import Round2vColdMatrix

noncomputable section
open Set Metric
open scoped BigOperators
namespace HopfSpec.VolumeFlow.Cold.Calc

private theorem bounds {x : ProfilePoint} (h : x∈box) :
    |a x|≤1/100 ∧ |x 0|≤101/100 ∧ |x 1-freshEnergy|≤3/1000 ∧
      |x 2-1|≤1/10000 ∧ |x 3|≤1/1000 := by
  have h0 : 99/100≤x 0 := h.1 0
  have H0 : x 0≤101/100 := h.2 0
  have h1 : 3/50≤x 1 := h.1 1
  have H1 : x 1≤13/200 := h.2 1
  have h2 : 9999/10000≤x 2 := h.1 2
  have H2 : x 2≤10001/10000 := h.2 2
  have h3 : -1/1000≤x 3 := h.1 3
  have H3 : x 3≤1/1000 := h.2 3
  simp only [a,freshEnergy,abs_le]
  exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩,
    ⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩

private theorem times {a b x y : ℝ} (u : |a|≤x) (v : |b|≤y) : |a*b|≤x*y := by
  rw [abs_mul]
  exact mul_le_mul u v (abs_nonneg _) ((abs_nonneg _).trans u)

theorem row_norm {x : ProfilePoint} (hx : x∈box) (i : Fin 4) :
    ∑ j : Fin 4, |S x i j| ≤ 20 := by
  obtain ⟨ha,hv,he,hn,hj⟩ := bounds hx
  have aa : |(a x)^2| ≤ (1/100:ℝ)*(1/100) := by simpa [pow_two] using times ha ha
  have u := abs_le.mp ha
  have v := abs_le.mp hv
  have e := abs_le.mp he
  have n := abs_le.mp hn
  have d := abs_le.mp aa
  have b0 : |m00 x|≤1 := by unfold m00 c; rw [abs_le]; constructor <;> linarith
  have b10 : |m10 x|≤1 := by unfold m10 c; rw [abs_le]; constructor <;> linarith
  have b11 : |m11 x|≤1 := by unfold m11; rw [abs_le]; constructor <;> linarith
  have b12 : |m12 x|≤13 := by unfold m12; rw [abs_le]; constructor <;> linarith
  have b30 : |m30 x|≤1 := by
    have t := times hv hj
    rw [show m30 x=(-40)*(x 0*x 3) by unfold m30; ring,abs_mul]
    norm_num; linarith
  have b33 : |m33 x|≤1 := by
    rw [show m33 x= -20*(2*a x+(a x)^2) by unfold m33 a; ring, abs_le]
    constructor <;> linarith
  fin_cases i <;> simp [Fin.sum_univ_four,S] <;> linarith

theorem row_diff {x y : ProfilePoint} (hx : x∈box) (hy : y∈box) (i : Fin 4) :
    ∑ j : Fin 4, |(S x-S y) i j| ≤ 100*‖x-y‖ := by
  obtain ⟨ax,vx,_,_,jx⟩ := bounds hx
  obtain ⟨ay,vy,_,_,jy⟩ := bounds hy
  let M := ‖x-y‖
  have pos : 0≤M := norm_nonneg _
  have D (i : Fin 4) : |x i-y i|≤M := norm_le_pi_norm (x-y) i
  have D0 : |a x-a y|≤M := by simpa [a] using D 0
  have sq : |(a x)^2-(a y)^2| ≤ (2/100)*M := by
    rw [show (a x)^2-(a y)^2=(a x-a y)*(a x+a y) by ring]
    calc
      _ ≤ M*(1/100+1/100) := times D0 ((abs_add_le _ _).trans (add_le_add ax ay))
      _ = _ := by ring
  have b0 : |m00 x-m00 y|≤40*M := by
    rw [show m00 x-m00 y=(-40)*(a x-a y) by unfold m00; ring,abs_mul]; norm_num; linarith
  have b10 : |m10 x-m10 y|≤54*M := by
    have h (z : ℝ) (hz : |z|≤M) := abs_le.mp hz
    have p := h _ D0
    have r := h _ (D 1)
    have s := h _ (D 2)
    have sqb := abs_le.mp sq
    unfold m10 c; rw [abs_le]; constructor <;> linarith
  have b11 : |m11 x-m11 y|≤20*M := by
    rw [show m11 x-m11 y=(-20)*(a x-a y) by unfold m11; ring,abs_mul]; norm_num; linarith
  have b12 : |m12 x-m12 y|≤13*M := by
    rw [show m12 x-m12 y=(-(62/5))*(x 0-y 0) by unfold m12; ring,abs_mul]; simp only [abs_neg,abs_of_pos (by norm_num : (0:ℝ)<62/5)]; linarith [D 0]
  have b30 : |m30 x-m30 y|≤41*M := by
    have p := times vx (D 3)
    have r := times (D 0) jy
    have sum := abs_add_le (x 0*(x 3-y 3)) ((x 0-y 0)*y 3)
    rw [show m30 x-m30 y=(-40)*(x 0*(x 3-y 3)+(x 0-y 0)*y 3) by unfold m30; ring,abs_mul]
    norm_num; linarith
  have b33 : |m33 x-m33 y|≤41*M := by
    have p := times (D 0) ((abs_add_le _ _).trans (add_le_add vx vy))
    rw [show m33 x-m33 y=(-20)*((x 0-y 0)*(x 0+y 0)) by unfold m33; ring,abs_mul]
    norm_num; linarith
  change _ ≤ 100*M
  fin_cases i <;> simp [Fin.sum_univ_four,S] <;> linarith

private theorem apply_bound (B : Matrix (Fin 4) (Fin 4) ℝ) {K : ℝ} (hk : 0≤K)
    (rows : ∀ i, (∑ j, |B i j|)≤K) (h : ProfilePoint) : ‖B.mulVec h‖≤K*‖h‖ := by
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg hk (norm_nonneg _))).mpr
  intro i
  change |∑ j, B i j*h j|≤_
  calc
    _ ≤ ∑ j, |B i j*h j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, |B i j| * ‖h‖ := Finset.sum_le_sum (fun j _ => times le_rfl (norm_le_pi_norm h j))
    _ = (∑ j, |B i j|) * ‖h‖ := (Finset.sum_mul ..).symm
    _ ≤ _ := mul_le_mul_of_nonneg_right (rows i) (norm_nonneg _)

theorem shifted_bound {x : ProfilePoint} (hx : x∈box) (h : ProfilePoint) :
    ‖fderiv ℝ field x h+20 • h‖≤20*‖h‖ := by
  rw [shifted]; exact apply_bound _ (by norm_num) (row_norm hx) h

theorem jacobian_lip {x y : ProfilePoint} (hx : x∈box) (hy : y∈box) (h : ProfilePoint) :
    ‖fderiv ℝ field x h-fderiv ℝ field y h‖≤100*‖x-y‖*‖h‖ := by
  have id : fderiv ℝ field x h-fderiv ℝ field y h=(S x-S y).mulVec h := by
    rw [Matrix.sub_mulVec,←shifted,←shifted]; abel
  rw [id]; exact apply_bound _ (by positivity) (row_diff hx hy) h
end HopfSpec.VolumeFlow.Cold.Calc
