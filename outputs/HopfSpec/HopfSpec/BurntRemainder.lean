import HopfSpec.BurntTail

noncomputable section
open Set Metric
namespace HopfSpec

private abbrev V := zndVolume 0
private abbrev T := zndTemperature 0
private abbrev P := gammaG*freshEnergy

/-- The mean-value inequality in mathlib (Gouëzel and Kudryashov) on Iic 0. -/
private theorem exp_negative_lip {u v : ℝ} (hu : u ≤ 0) (hv : v ≤ 0) :
    |Real.exp u - Real.exp v| ≤ |u-v| := by
  have h := (convex_Iic (0:ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) (C := 1)
    (fun x hx => by simpa [Real.norm_eq_abs] using (Real.exp_le_one_iff.mpr hx)) hv hu
  simpa [Real.norm_eq_abs] using h

private theorem arrhenius_lip {a t u : ℝ} (ha : a ∈ Icc leftParam rightParam)
    (ht : |t| ≤ 1/100) (hu : |u| ≤ 1/100) :
    |ignition a (T+t)-ignition a (T+u)| ≤ 12*|t-u| := by
  have ha0 : 0 ≤ a := (by norm_num [leftParam] : 0 ≤ leftParam).trans ha.1
  have ha3 : a ≤ 3 := ha.2
  have lower {s : ℝ} (h : |s| ≤ 1/100) : 1/2 ≤ T+s-ignitionTemp := by
    dsimp [ignitionTemp]
    linarith only [burntTemperature_certified.1,(abs_le.mp h).1]
  have dt := lower ht
  have du := lower hu
  have dt' : 0 < T+t-ignitionTemp := by linarith
  have du' : 0 < T+u-ignitionTemp := by linarith
  simp only [ignition,if_pos (sub_pos.mp dt'),if_pos (sub_pos.mp du')]
  refine (exp_negative_lip (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr ha0) dt'.le)
    (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr ha0) du'.le)).trans ?_
  rw [show -a/(T+t-ignitionTemp)- -a/(T+u-ignitionTemp) =
    a*(t-u)/((T+t-ignitionTemp)*(T+u-ignitionTemp)) by field_simp; ring,
    abs_div,abs_mul,abs_of_nonneg ha0,abs_of_pos (mul_pos dt' du'),div_le_iff₀ (mul_pos dt' du')]
  have prod := mul_le_mul dt du (by norm_num) dt'.le
  nlinarith only [mul_le_mul_of_nonneg_right (show a ≤ 12*((T+t-ignitionTemp)*(T+u-ignitionTemp)) by
    linarith only [ha3,prod]) (abs_nonneg (t-u))]

def burntRemainder (a : ℝ) (x : ProfilePoint) : ProfilePoint :=
  profileField a (burntPoint+x) - (burntJacobian a).mulVec x

private def terms (a : ℝ) (x : ProfilePoint) : ProfilePoint :=
  let u := x 0
  let q := u*u
  let j := 20*((2*V)*(u*x 3)+q*x 3)
  ![-20*q,20*((3*V/2-1-P)*q-u*x 1-heat*(u*x 2+u*x 3)+(q*u)/2),
    j,rate a*((ignition a (T+x 1)-ignition a T)*x 2)-j]

private theorem expansion (a : ℝ) {x : ProfilePoint} (hx : ‖x‖ ≤ 1/100) :
    burntRemainder a x = terms a x := by
  have u : |x 0| ≤ 1/100 := (norm_le_pi_norm x 0).trans hx
  have hv : (burntPoint+x) 0 ≠ 0 := (show 0 < V+x 0 by
    linarith only [burntVolume_certified.1,(abs_le.mp u).1]).ne'
  obtain ⟨hm,he⟩ := burntGas_zeros
  unfold gasMomentum at hm
  unfold gasEnergy at he
  rw [burntRemainder,profileField_eq_components a hv]
  funext i
  fin_cases i <;> simp [terms,burntJacobian,burntPoint,Matrix.mulVec,dotProduct,Fin.sum_univ_succ,
    gasMomentum,gasEnergy,diffusivity]
  · linear_combination 20*hm
  · linear_combination 20*(V+x 0)*he
  · ring
  · ring

/-- Coordinate oscillation on a closed sup-norm ball. -/
private def Osc (r c : ℝ) (f : ProfilePoint → ℝ) :=
  ∀ x y, ‖x‖ ≤ r → ‖y‖ ≤ r → |f x-f y| ≤ c*dist x y

private theorem osc_add {r b c f g} (hf : Osc r b f) (hg : Osc r c g) :
    Osc r (b+c) (fun x => f x+g x) := by
  intro x y hx hy
  rw [show (f x+g x)-(f y+g y)=(f x-f y)+(g x-g y) by ring,add_mul]
  exact (abs_add_le _ _).trans (add_le_add (hf x y hx hy) (hg x y hx hy))

private theorem osc_sub {r b c f g} (hf : Osc r b f) (hg : Osc r c g) :
    Osc r (b+c) (fun x => f x-g x) := by
  intro x y hx hy
  rw [show (f x-g x)-(f y-g y)=(f x-f y)-(g x-g y) by ring,add_mul]
  exact (abs_sub _ _).trans (add_le_add (hf x y hx hy) (hg x y hx hy))

private theorem osc_scale {r b c d f} (hf : Osc r b f) (hc : |c| ≤ d) :
    Osc r (d*b) (fun x => c*f x) := by
  intro x y hx hy
  rw [←mul_sub,abs_mul,mul_assoc]
  exact mul_le_mul hc (hf x y hx hy) (abs_nonneg _) ((abs_nonneg _).trans hc)

private theorem osc_product {r b c B C f g} (hf : Osc r b f) (hg : Osc r c g)
    (bf : ∀ x, ‖x‖ ≤ r → |f x| ≤ B) (bg : ∀ x, ‖x‖ ≤ r → |g x| ≤ C) :
    Osc r (B*c+C*b) (fun x => f x*g x) := by
  intro x y hx hy
  rw [show f x*g x-f y*g y=f x*(g x-g y)+g y*(f x-f y) by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul,abs_mul,add_mul,mul_assoc,mul_assoc]
  exact add_le_add (mul_le_mul (bf x hx) (hg x y hx hy) (abs_nonneg _) ((abs_nonneg _).trans (bf x hx)))
    (mul_le_mul (bg y hy) (hf x y hx hy) (abs_nonneg _) ((abs_nonneg _).trans (bg y hy)))

private theorem osc_mono {r b c f} (hf : Osc r b f) (h : b ≤ c) : Osc r c f := by
  intro x y hx hy
  exact (hf x y hx hy).trans (mul_le_mul_of_nonneg_right h dist_nonneg)

/-- A quantitative remainder bound in the original four profile variables.
The rate parameter is explicit so sharper certified calibration intervals can be used. -/
theorem burnt_remainder_lipschitz {a r : ℝ} (ha : a ∈ Icc leftParam rightParam)
    (hr : 0 ≤ r) (hr' : r ≤ 1/100) :
    LipschitzOnWith (Real.toNNReal ((200+24*|rate a|)*r)) (burntRemainder a) (closedBall 0 r) := by
  let X (i : Fin 4) (x : ProfilePoint) := x i
  have bd i x (h : ‖x‖ ≤ r) : |X i x| ≤ r := (norm_le_pi_norm x i).trans h
  have coord i : Osc r 1 (X i) := fun x y _ _ => by simpa [X] using dist_le_pi_dist x y i
  have quad i j := osc_product (coord i) (coord j) (bd i) (bd j)
  have qb i j x (h : ‖x‖ ≤ r) : |X i x*X j x| ≤ r*r := by
    rw [abs_mul]; exact mul_le_mul (bd i x h) (bd j x h) (abs_nonneg _) hr
  have cube i := osc_product (quad 0 0) (coord i) (qb 0 0) (bd i)
  have rr : r*r ≤ r := mul_le_of_le_one_right hr (by linarith)
  have q i j := osc_mono (quad i j) (show r*1+r*1 ≤ 2*r by ring_nf; rfl)
  have c i := osc_mono (cube i) (show r*r*1+r*(r*1+r*1) ≤ 3*r by nlinarith only [rr])
  have v := burntVolume_certified
  have hg : |3*V/2-1-P| ≤ 1 := by
    rw [abs_le]; dsimp [P,gammaG,freshEnergy]; constructor <;> linarith only [v.1,v.2]
  have hv : |2*V| ≤ 1 := by rw [abs_le]; constructor <;> linarith only [v.1,v.2]
  have hq := osc_scale (q 0 0) hg
  have he := osc_scale (osc_add (q 0 2) (q 0 3)) (show |heat| ≤ 1 by rw [abs_le]; norm_num [heat])
  have henergy := osc_scale (osc_add (osc_sub (osc_sub hq (q 0 1)) he)
    (osc_scale (c 0) (show |(1/2:ℝ)| ≤ 1/2 by rw [abs_le]; norm_num)))
    (show |(20:ℝ)| ≤ 20 by norm_num)
  have hj := osc_scale (osc_add (osc_scale (q 0 3) hv) (c 3))
    (show |(20:ℝ)| ≤ 20 by norm_num)
  let g (x : ProfilePoint) := ignition a (T+x 1)-ignition a T
  have go : Osc r 12 g := by
    intro x y hx hy
    dsimp [g]
    rw [sub_sub_sub_cancel_right]
    exact (arrhenius_lip ha ((bd 1 x hx).trans hr') ((bd 1 y hy).trans hr')).trans
      (mul_le_mul_of_nonneg_left (dist_le_pi_dist x y 1) (by norm_num))
  have gb x (hx : ‖x‖ ≤ r) : |g x| ≤ 12*r := by
    simpa [g] using (arrhenius_lip (a := a) (t := x 1) (u := 0) ha ((bd 1 x hx).trans hr') (by norm_num)).trans
      (mul_le_mul_of_nonneg_left (by simpa using bd 1 x hx) (by norm_num) : 12*|x 1-0| ≤ 12*r)
  have hchem := osc_scale (osc_product go (coord 2) gb (bd 2)) (le_refl |rate a|)
  have rz := mul_nonneg (abs_nonneg (rate a)) hr
  have each i : Osc r ((200+24*|rate a|)*r) (fun x => terms a x i) := by
    fin_cases i
    · exact osc_mono (osc_scale (q 0 0) (show |(-20:ℝ)| ≤ 20 by norm_num)) (by nlinarith only [hr,rz])
    · have h := osc_mono henergy (c := (200+24*|rate a|)*r) (by nlinarith only [hr,rz])
      change Osc r _ (fun x => 20*((3*V/2-1-P)*(x 0*x 0)-x 0*x 1-heat*(x 0*x 2+x 0*x 3)+(x 0*x 0*x 0)/2))
      simpa only [X,div_eq_inv_mul,mul_one] using h
    · exact osc_mono hj (by nlinarith only [hr,rz])
    · exact osc_mono (osc_sub hchem hj) (by nlinarith only [hr,rz])
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  have bx := mem_closedBall_zero_iff.mp hx
  have by' := mem_closedBall_zero_iff.mp hy
  rw [expansion a (bx.trans hr'),expansion a (by'.trans hr'),Real.coe_toNNReal _ (by positivity)]
  apply (dist_pi_le_iff (by positivity)).mpr
  exact fun i => each i x y bx by'

end HopfSpec
