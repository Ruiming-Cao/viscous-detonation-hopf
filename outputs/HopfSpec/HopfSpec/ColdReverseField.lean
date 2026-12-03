import HopfSpec.ColdSlice

noncomputable section
open Set Metric
namespace HopfSpec

def reverseColdCenter : CutoffPoint := ![-88/10^10,23/10^10]
def reverseColdWidth : ℝ := 2/10^10
def reverseColdBox : Set CutoffPoint := closedBall reverseColdCenter reverseColdWidth
def reverseColdFlux : ℝ := 37/10^11
def reverseColdInput (c : CutoffPoint) : TailCoord := ![c 0,c 1,reverseColdFlux]
def reverseColdTime : ℝ := 1/100

theorem reverse_box_interior : reverseColdCenter ∈ interior reverseColdBox :=
  ball_subset_interior_closedBall (mem_ball_self (by norm_num [reverseColdWidth]))

theorem reverse_box_bounds {c : CutoffPoint} (hc : c ∈ reverseColdBox) :
    c 0 ∈ Icc (-90/10^10:ℝ) (-86/10^10) ∧ c 1 ∈ Icc (21/10^10:ℝ) (25/10^10) := by
  have b := (dist_pi_le_iff (by norm_num [reverseColdWidth] : 0 ≤ reverseColdWidth)).mp
    (show dist c reverseColdCenter ≤ reverseColdWidth from hc)
  have h₀ : |c 0-(-88/10^10)| ≤ 2/10^10 := b 0
  have h₁ : |c 1-23/10^10| ≤ 2/10^10 := b 1
  rw [abs_le] at h₀ h₁
  exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩

theorem reverse_input_small {c : CutoffPoint} (hc : c ∈ reverseColdBox) :
    ‖reverseColdInput c‖ ≤ 1/10^8 := by
  obtain ⟨x,y⟩ := reverse_box_bounds hc
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 1/10^8)).2
  intro i
  fin_cases i
  · change |c 0| ≤ _
    exact abs_le.mpr ⟨by linarith only [x.1],by linarith only [x.2]⟩
  · change |c 1| ≤ _
    exact abs_le.mpr ⟨by linarith only [y.1],by linarith only [y.2]⟩
  · norm_num [reverseColdInput,reverseColdFlux]

/-- Linear part of the cold ODE in the backward spatial direction. -/
def reverseColdLinear : TailCoord →L[ℝ] TailCoord :=
  let P := fun i : Fin 3 => ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i
  ContinuousLinearMap.pi ![(49377/2500:ℝ) • P 0 + (4:ℝ) • P 1,
    (623/2500:ℝ) • P 0 + (20:ℝ) • P 1,(20:ℝ) • P 2]

theorem reverse_linear_apply (b : TailCoord) : reverseColdLinear b =
    ![(49377/2500)*b 0+4*b 1,(623/2500)*b 0+20*b 1,20*b 2] := by
  funext i
  fin_cases i <;> rfl

theorem reverse_linear_bound (b : TailCoord) : ‖reverseColdLinear b‖ ≤ 24*‖b‖ := by
  have co (i : Fin 3) : |b i| ≤ ‖b‖ := norm_le_pi_norm b i
  have pair {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x+y ≤ 24) :
      |x*b 0+y*b 1| ≤ 24*‖b‖ := by
    calc
      _ ≤ |x*b 0|+|y*b 1| := abs_add_le .. 
      _ ≤ x*‖b‖+y*‖b‖ := by
        rw [abs_mul,abs_mul,abs_of_nonneg hx,abs_of_nonneg hy]
        exact add_le_add (mul_le_mul_of_nonneg_left (co 0) hx) (mul_le_mul_of_nonneg_left (co 1) hy)
      _ ≤ _ := by simpa only [add_mul] using mul_le_mul_of_nonneg_right hxy (norm_nonneg b)
  rw [reverse_linear_apply]
  apply (pi_norm_le_iff_of_nonneg (by positivity : 0 ≤ 24*‖b‖)).2
  intro i
  fin_cases i
  · exact pair (by norm_num) (by norm_num) (by norm_num)
  · exact pair (by norm_num) (by norm_num) (by norm_num)
  · change |20*b 2| ≤ _
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<20)]
    linarith only [co 2,norm_nonneg b]

def reverseColdRemainder (b : TailCoord) : TailCoord :=
  let x := b 0
  ![20*x*x,20*x*(b 1+(gammaG*freshEnergy-1/2-x/2)*x),20*(2+x)*x*b 2]

theorem reverse_field_split (b : TailCoord) : -coldField b=reverseColdLinear b+reverseColdRemainder b := by
  rw [reverse_linear_apply]
  funext i
  fin_cases i <;> simp [coldField,reverseColdRemainder,gammaG,freshEnergy,diffusivity] <;> ring

theorem reverse_remainder_bound {r : ℝ} (hr' : r ≤ 1/1000)
    {b : TailCoord} (hb : ‖b‖ ≤ r) : ‖reverseColdRemainder b‖ ≤ 60*r^2 := by
  have co (i : Fin 3) : |b i| ≤ r := (norm_le_pi_norm b i).trans hb
  have hx := abs_le.mp (co 0)
  have v : |gammaG*freshEnergy-1/2-b 0/2| ≤ 1 := by
    unfold gammaG freshEnergy
    exact abs_le.mpr ⟨by linarith only [hx.2,hr'],by linarith only [hx.1,hr']⟩
  have w : |2+b 0| ≤ 3 := abs_le.mpr ⟨by linarith only [hx.1,hr'],by linarith only [hx.2,hr']⟩
  have prod {u v : ℝ} {U V : ℝ} (hu : |u| ≤ U) (hv : |v| ≤ V) : |u*v| ≤ U*V := by
    rw [abs_mul]; exact mul_le_mul hu hv (abs_nonneg _) ((abs_nonneg _).trans hu)
  have twenty : |(20:ℝ)| ≤ 20 := by norm_num
  have inner : |b 1+(gammaG*freshEnergy-1/2-b 0/2)*b 0| ≤ 2*r :=
    (abs_add_le ..).trans (by linarith only [co 1,prod v (co 0)])
  apply (pi_norm_le_iff_of_nonneg (by positivity : 0 ≤ 60*r^2)).2
  intro i
  fin_cases i
  · change |20*b 0*b 0| ≤ _
    nlinarith only [prod (prod twenty (co 0)) (co 0),sq_nonneg r]
  · change |20*b 0*_| ≤ _
    nlinarith only [prod (prod twenty (co 0)) inner,sq_nonneg r]
  · change |20*(2+b 0)*b 0*b 2| ≤ _
    nlinarith only [prod (prod (prod twenty w) (co 0)) (co 2)]

/-- Every small input has a backward solution on the entire prescribed step. -/
theorem reverse_cold_run {b : TailCoord} (hb : ‖b‖ ≤ 1/10^8) :
    ∃ u : ℝ → TailCoord, u 0=b ∧ solvesOn (fun _ x => -coldField x) u 0 reverseColdTime ∧
      ∀ t ∈ Icc 0 reverseColdTime, ‖u t‖ ≤ 2/10^8 := by
  let D := closedBall b (1/10^8)
  have small {x : TailCoord} (hx : x ∈ D) : ‖x‖ ≤ 2/10^8 := by
    have h := dist_triangle x b 0
    rw [dist_zero_right,dist_zero_right] at h
    linarith only [h,hb,show dist x b ≤ 1/10^8 from hx]
  have sm : ContDiff ℝ 1 (fun x => -coldField x) := by
    apply ContDiff.neg
    have c (r : ℝ) : ContDiff ℝ 1 (fun _ : TailCoord => r) := contDiff_const
    have X (i : Fin 3) : ContDiff ℝ 1 (fun b : TailCoord => b i) := contDiff_apply ℝ ℝ i
    have v := (c 1).add (X 0)
    apply contDiff_pi.mpr
    intro i
    fin_cases i
    · exact ((((v.sub (c _)).mul (X 0)).add ((c gammaG).mul (X 1))).neg).div_const diffusivity
    · exact (v.mul (((((X 0).pow 2).div_const 2).sub (X 1)).sub ((c _).mul (X 0)))).div_const diffusivity
    · exact (((v.pow 2).neg).mul (X 2)).div_const diffusivity
  obtain ⟨K,hK⟩ := (isCompact_closedBall b (1/10^8)).exists_bound_of_continuousOn
    (sm.continuous_fderiv (by norm_num)).continuousOn
  have lip := tubeLipschitz_of_jacobian
    (fun x (_ : x ∈ D) => (sm.differentiable (by norm_num) x).hasFDerivAt.hasFDerivWithinAt) hK
  have speed (x : TailCoord) (hx : x ∈ D) : ‖-coldField x‖ ≤ 5/10^7 := by
    rw [reverse_field_split]
    have h := reverse_remainder_bound (by norm_num) (small hx)
    linarith only [norm_add_le (reverseColdLinear x) (reverseColdRemainder x),h,reverse_linear_bound x,small hx]
  let pb : PicardLindelof TailCoord := {
    toFun := fun _ x => -coldField x, tMin := 0, tMax := reverseColdTime,
    t₀ := ⟨0,le_rfl,by norm_num [reverseColdTime]⟩, x₀ := b,
    C := ⟨5/10^7,by norm_num⟩, R := ⟨1/10^8,by norm_num⟩, L := Real.toNNReal K,
    isPicardLindelof := {
      ht₀ := ⟨le_rfl,by norm_num [reverseColdTime]⟩, hR := by norm_num,
      lipschitz := fun _ _ => lip, cont := fun _ _ => continuousOn_const,
      norm_le := fun _ _ => speed, C_mul_le_R := by norm_num [reverseColdTime] } }
  obtain ⟨u,start,sol,box⟩ := picard_in_ball pb
  exact ⟨u,start,sol,fun t ht => small (box t ht)⟩

end HopfSpec
