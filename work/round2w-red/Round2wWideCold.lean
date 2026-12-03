import Round2vColdBounds
noncomputable section
open Set Metric
open scoped BigOperators
namespace HopfSpec.VolumeFlow.WideCold
open Cold.Calc
open private times apply_bound from Round2vColdRows

theorem coords {x : ProfilePoint} (h : x∈window) :
    11/20≤x 0 ∧ x 0≤11/10 ∧ 0≤x 1 ∧ x 1≤8/25 ∧
    49/50≤x 2 ∧ x 2≤51/50 ∧ -1/100≤x 3 ∧ x 3≤3/20 :=
  ⟨h.1 0,h.2 0,h.1 1,h.2 1,h.1 2,h.2 2,h.1 3,h.2 3⟩

private theorem magnitudes {x : ProfilePoint} (h : x∈window) :
    |a x|≤9/20 ∧ |x 0|≤11/10 ∧ |x 3|≤3/20 := by
  obtain ⟨v,V,_,_,_,_,j,J⟩ := coords h
  simp only [a,abs_le]
  exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩

theorem row_norm {x : ProfilePoint} (hx : x∈window) (i : Fin 4) :
    ∑ j : Fin 4, |S x i j| ≤ 28 := by
  obtain ⟨v,V,e,E,n,N,j,J⟩ := coords hx
  obtain ⟨ax,vx,jx⟩ := magnitudes hx
  have small : |(a x)^2| ≤ (9/20:ℝ)*(9/20) := by simpa [pow_two] using times ax ax
  have sup := (abs_le.mp small).2
  have loA : -(9/20)≤a x := by unfold a; linarith
  have hiA : a x≤1/10 := by unfold a; linarith
  have b0 : |m00 x|≤19 := by unfold m00 c; rw [abs_le]; constructor <;> linarith
  have b10 : |m10 x|≤10 := by
    unfold m10 c freshEnergy
    rw [abs_le]
    constructor
    · nlinarith only [sq_nonneg (a x+1/3),hiA,E,N]
    · nlinarith only [sup,hiA,e,n]
  have vpos : 0≤x 0 := by linarith
  have b112 : |m11 x|+|m12 x|≤16 := by
    unfold m11 m12 a
    rw [abs_mul,abs_mul,abs_of_nonneg vpos]
    by_cases h : x 0≤1
    · rw [abs_of_nonpos (sub_nonpos.mpr h)]; norm_num [abs_div]; linarith
    · rw [abs_of_nonneg (sub_nonneg.mpr (le_of_not_ge h))]; norm_num [abs_div]; linarith
  have b30 : |m30 x| ≤ 7 := by
    have t := times vx jx
    rw [show m30 x=(-40)*(x 0*x 3) by unfold m30; ring, abs_mul]
    norm_num; linarith
  have b33 : |m33 x| ≤ 18 := by
    rw [show m33 x= -20*(2*a x+(a x)^2) by unfold m33 a; ring,abs_le]
    constructor <;> nlinarith only [sup,loA,hiA,sq_nonneg (a x)]
  fin_cases i <;> simp [Fin.sum_univ_four,S] <;> linarith

theorem row_diff {x y : ProfilePoint} (hx : x∈window) (hy : y∈window) (i : Fin 4) :
    ∑ j : Fin 4, |(S x-S y) i j| ≤ 120*‖x-y‖ := by
  obtain ⟨ax,vx,jx⟩ := magnitudes hx
  obtain ⟨ay,vy,jy⟩ := magnitudes hy
  let M := ‖x-y‖
  have pos : 0≤M := norm_nonneg _
  have D (i : Fin 4) : |x i-y i|≤M := norm_le_pi_norm (x-y) i
  have D0 : |a x-a y|≤M := by simpa [a] using D 0
  have sq : |(a x)^2-(a y)^2| ≤ (9/10)*M := by
    rw [show (a x)^2-(a y)^2=(a x-a y)*(a x+a y) by ring]
    calc
      _ ≤ M*(9/20+9/20) := times D0 ((abs_add_le _ _).trans (add_le_add ax ay))
      _ = _ := by ring
  have b0 : |m00 x-m00 y|≤40*M := by
    rw [show m00 x-m00 y=(-40)*(a x-a y) by unfold m00; ring,abs_mul]; norm_num; linarith
  have b10 : |m10 x-m10 y|≤80*M := by
    have p := abs_le.mp D0
    have r := abs_le.mp (D 1)
    have s := abs_le.mp (D 2)
    have sqb := abs_le.mp sq
    unfold m10 c; rw [abs_le]; constructor <;> linarith
  have b11 : |m11 x-m11 y|≤20*M := by
    rw [show m11 x-m11 y=(-20)*(a x-a y) by unfold m11; ring,abs_mul]; norm_num; linarith
  have b12 : |m12 x-m12 y|≤13*M := by
    rw [show m12 x-m12 y=(-(62/5))*(x 0-y 0) by unfold m12; ring,abs_mul]
    simp only [abs_neg,abs_of_pos (by norm_num : (0:ℝ)<62/5)]; linarith [D 0]
  have b30 : |m30 x-m30 y|≤50*M := by
    have p := times vx (D 3)
    have r := times (D 0) jy
    have sum := abs_add_le (x 0*(x 3-y 3)) ((x 0-y 0)*y 3)
    rw [show m30 x-m30 y=(-40)*(x 0*(x 3-y 3)+(x 0-y 0)*y 3) by unfold m30; ring,abs_mul]
    norm_num; linarith
  have b33 : |m33 x-m33 y|≤44*M := by
    have p := times (D 0) ((abs_add_le _ _).trans (add_le_add vx vy))
    rw [show m33 x-m33 y=(-20)*((x 0-y 0)*(x 0+y 0)) by unfold m33; ring,abs_mul]
    norm_num; linarith
  change _ ≤ 120*M
  fin_cases i <;> simp [Fin.sum_univ_four,S] <;> linarith

theorem shift_bound {x : ProfilePoint} (hx : x∈window) (h : ProfilePoint) :
    ‖fderiv ℝ Cold.F x h+(20:ℝ) • h‖ ≤ 28*‖h‖ := by
  have r : ‖fderiv ℝ Cold.Calc.field x h + 20 • h‖≤28*‖h‖ := by
    rw [shifted]; exact apply_bound _ (by norm_num) (row_norm hx) h
  simpa only [←Nat.cast_smul_eq_nsmul ℝ,Nat.cast_ofNat] using r

theorem jac_lip {x y : ProfilePoint} (hx : x∈window) (hy : y∈window) (h : ProfilePoint) :
    ‖fderiv ℝ Cold.F x h-fderiv ℝ Cold.F y h‖ ≤ 120*‖x-y‖*‖h‖ := by
  have id : fderiv ℝ Cold.F x h-fderiv ℝ Cold.F y h=(S x-S y).mulVec h := by
    rw [Matrix.sub_mulVec,←shifted,←shifted]; abel
  rw [id]; exact apply_bound _ (by positivity) (row_diff hx hy) h

end HopfSpec.VolumeFlow.WideCold
