import Round2qFlow
import LeftArcCalibrated

noncomputable section
open Set Metric
open scoped Topology NNReal
namespace HopfSpec.VolumeFlow

def lower : ProfilePoint := ![11/20,0,49/50,-1/100]
def upper : ProfilePoint := ![11/10,8/25,51/50,3/20]
def window := Icc lower upper
def gas (y : ProfilePoint) : ProfilePoint := ![y 0,y 1,y 2-y 3,y 3]
def encode (x : ProfilePoint) : ProfilePoint :=
  ![(burntPoint+x) 0,(burntPoint+x) 1,x 2+x 3,x 3]
def decode (y : ProfilePoint) : ProfilePoint := gas y-burntPoint
def field (y : ProfilePoint) : ProfilePoint :=
  let d := profileField leftParam (gas y)
  ![d 0,d 1,d 2+d 3,d 3]

private theorem spec {y : ProfilePoint} (yw : y∈window) :
    field y = ![20*gasMomentum (y 0) (y 1), 20*y 0*gasEnergy (y 0) (y 1) (y 2-y 3) (y 3),
      rate leftParam*ignition leftParam (y 1)*(y 2-y 3),
      rate leftParam*ignition leftParam (y 1)*(y 2-y 3)-20*(y 0)^2*y 3] := by
  have hv : 11/20≤y 0 := yw.1 0
  unfold field
  rw [profileField_eq_components leftParam (show gas y 0≠0 by change y 0≠0; linarith)]
  funext i
  fin_cases i <;> simp [gas,diffusivity] <;> ring

private theorem burn {e : ℝ} (he : e≤8/25) : 0 ≤ ignition leftParam e ∧ ignition leftParam e≤1/256 := by
  unfold ignition
  split_ifs with hot
  · refine ⟨(Real.exp_pos _).le,?_⟩
    have ex : -leftParam/(e-ignitionTemp) ≤ -8 := by
      apply (div_le_iff₀ (sub_pos.mpr hot)).mpr
      norm_num [leftParam,ignitionTemp] at *; linarith
    apply (Real.exp_le_exp.mpr ex).trans
    rw [Real.exp_neg,one_div]
    apply (inv_le_inv₀ (Real.exp_pos _) (by norm_num : (0:ℝ)<256)).mpr
    have h : (2:ℝ)≤Real.exp 1 := by linarith only [Real.add_one_le_exp (1:ℝ)]
    have e8 : Real.exp 8=(Real.exp 1)^8 := by
      simpa only [Nat.cast_ofNat,mul_one,one_mul] using (Real.exp_nat_mul 1 8)
    rw [e8]
    exact (by norm_num : (256:ℝ)≤2^8).trans (pow_le_pow_left₀ (by norm_num) h 8)
  · norm_num

private theorem source_bound {y : ProfilePoint} (yw : y∈window) :
    0≤rate leftParam*ignition leftParam (y 1)*(y 2-y 3) ∧
      rate leftParam*ignition leftParam (y 1)*(y 2-y 3)≤1/20 := by
  have e : y 1≤8/25 := yw.2 1
  have zlo : 49/50≤y 2 := yw.1 2
  have zhi : y 2≤51/50 := yw.2 2
  have jlo : -1/100≤y 3 := yw.1 3
  have jhi : y 3≤3/20 := yw.2 3
  have rb := LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at rb
  have rp : 0≤rate leftParam := by linarith only [rb.1]
  have ru : rate leftParam≤10 := by linarith only [rb.2]
  have z : 0≤y 2-y 3 := by linarith
  have sp := burn e
  refine ⟨mul_nonneg (mul_nonneg rp sp.1) z,?_⟩
  calc _ ≤ (10*(1/256))*(103/100) := mul_le_mul (mul_le_mul ru sp.2 sp.1 (by norm_num)) (by linarith) z (by norm_num)
       _ ≤ 1/20 := by norm_num

theorem face_control {x : ProfilePoint} (nx : 999/1000≤x 2 ∧ x 2≤1001/1000) :
    ∀ i, ((∀ y∈window, y i=lower i → 0≤field y i) ∧
      (∀ y∈window, y i=upper i → field y i≤0)) ∨
      (∀ y∈window, ∀ t∈Icc (0:ℝ) (1/4), x i+t*field y i∈Icc (lower i) (upper i)) := by
  intro i
  fin_cases i
  · left; constructor <;> intro y hy he
    · have e : y 1≤8/25 := hy.2 1
      change y 0 = 11/20 at he
      rw [spec hy]; change 0≤20*gasMomentum _ _
      unfold gasMomentum gammaG freshEnergy; rw [he]; linarith
    · have e : 0≤y 1 := hy.1 1
      change y 0=11/10 at he
      rw [spec hy]; change 20*gasMomentum _ _≤0
      unfold gasMomentum gammaG freshEnergy; rw [he]; linarith
  · left; constructor <;> intro y hy he
    · have v : 11/20≤y 0 := hy.1 0
      have w : y 0≤11/10 := hy.2 0
      have n : y 2≤51/50 := hy.2 2
      change y 1=0 at he
      rw [spec hy]; change 0≤20*y 0*gasEnergy _ _ _ _
      apply mul_nonneg (by linarith) 
      unfold gasEnergy gammaG freshEnergy heat; rw [he]
      nlinarith only [sq_nonneg (y 0-1),w,n]
    · have v : 11/20≤y 0 := hy.1 0
      have w : y 0≤11/10 := hy.2 0
      have n : 49/50≤y 2 := hy.1 2
      change y 1=8/25 at he
      rw [spec hy]; change 20*y 0*gasEnergy _ _ _ _≤0
      apply mul_nonpos_of_nonneg_of_nonpos (by linarith)
      unfold gasEnergy gammaG freshEnergy heat; rw [he]
      nlinarith only [mul_nonneg (sub_nonneg.mpr v) (sub_nonneg.mpr w),v,n]
  · right
    intro y hy t ht
    have s := source_bound hy
    rw [spec hy]
    change 49/50≤x 2+t*(rate leftParam*ignition leftParam (y 1)*(y 2-y 3)) ∧ x 2+t*(rate leftParam*ignition leftParam (y 1)*(y 2-y 3))≤51/50
    have hl := mul_nonneg ht.1 s.1
    have hu := mul_le_mul ht.2 s.2 s.1 (by norm_num : (0:ℝ)≤1/4)
    constructor <;> linarith only [hl,hu,nx.1,nx.2]
  · left; constructor <;> intro y hy he
    · change y 3= -1/100 at he
      have h := (source_bound hy).1
      rw [spec hy]; change 0≤rate _*_*(y 2-y 3)-20*(y 0)^2*y 3
      rw [he] at h ⊢; nlinarith [sq_nonneg (y 0)]
    · change y 3=3/20 at he
      have h := (source_bound hy).2
      have v : 11/20≤y 0 := hy.1 0
      rw [spec hy]; change rate _*_*(y 2-y 3)-20*(y 0)^2*y 3≤0
      rw [he] at h ⊢
      nlinarith only [h,sq_nonneg (y 0-11/20),v]

#print axioms face_control
end HopfSpec.VolumeFlow
