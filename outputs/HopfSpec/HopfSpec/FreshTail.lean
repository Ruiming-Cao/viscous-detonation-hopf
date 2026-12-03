import HopfSpec.ProfileEnds

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec

/-- Coordinates on the cold affine section z+j=1. -/
abbrev TailCoord := Fin 3 → ℝ
def freshChart (b : TailCoord) : ProfilePoint := ![1+b 0,freshEnergy+b 1,1-b 2,b 2]
def coldField (b : TailCoord) : TailCoord :=
  ![-((1+b 0-gammaG*freshEnergy)*b 0+gammaG*b 1)/diffusivity,
    (1+b 0)*((b 0)^2/2-b 1-gammaG*freshEnergy*b 0)/diffusivity,
    -(1+b 0)^2*b 2/diffusivity]
def tailEnergy (b : TailCoord) : ℝ := (b 0)^2+(b 1)^2+(b 2)^2
def energySlopeAt (b f : TailCoord) : ℝ := 2*(b 0*f 0+b 1*f 1+b 2*f 2)

theorem chart_range (w : ProfilePoint) :
    (∃ b, freshChart b = w) ↔ w 2 + w 3 = 1 := by
  constructor
  · rintro ⟨b,rfl⟩
    change (1-b 2)+b 2=1
    ring
  · intro h
    refine ⟨![w 0-1,w 1-freshEnergy,w 3],?_⟩
    funext i
    fin_cases i <;> simp [freshChart]
    linarith

theorem freshChart_injective : Function.Injective freshChart := by
  intro b c h
  funext i
  fin_cases i
  · exact add_left_cancel (congrFun h 0 : 1+b 0=1+c 0)
  · exact add_left_cancel (congrFun h 1 : freshEnergy+b 1=freshEnergy+c 1)
  · exact congrFun h 3

theorem freshChart_field (a : ℝ) {b : TailCoord} (hv : 0 < 1+b 0)
    (hc : freshEnergy+b 1 ≤ ignitionTemp) :
    profileField a (freshChart b) =
      ![coldField b 0,coldField b 1,-coldField b 2,coldField b 2] := by
  rw [profileField_eq_components a (show freshChart b 0 ≠ 0 from hv.ne')]
  have hi : ignition a (freshEnergy+b 1) = 0 := if_neg (not_lt.mpr hc)
  funext i
  fin_cases i <;> simp [freshChart,coldField,gasMomentum,gasEnergy,hi] <;> ring

private theorem coord_bounds {b : TailCoord} {r : ℝ} (hr : 0 ≤ r)
    (h : tailEnergy b ≤ r^2) (i : Fin 3) : |b i| ≤ r := by
  unfold tailEnergy at h
  apply abs_le_of_sq_le_sq _ hr
  fin_cases i
  · exact (show (b 0)^2 ≤ r^2 by linarith only [h,sq_nonneg (b 1),sq_nonneg (b 2)])
  · exact (show (b 1)^2 ≤ r^2 by linarith only [h,sq_nonneg (b 0),sq_nonneg (b 2)])
  · exact (show (b 2)^2 ≤ r^2 by linarith only [h,sq_nonneg (b 0),sq_nonneg (b 1)])

theorem norm_le_of_tailEnergy {b : TailCoord} {r : ℝ} (hr : 0 ≤ r) (h : tailEnergy b ≤ r^2) :
    ‖b‖ ≤ r := (pi_norm_le_iff_of_nonneg hr).2 fun i => coord_bounds hr h i

private theorem energy_ineq (x y j v c p : ℝ)
    (h₁ : 3/2 ≤ 2*(v-p)) (h₂ : 3/2 ≤ 2*v) (h₃ : 1 ≤ 2*v^2)
    (h₄ : v*y ≤ 1/100) (hcl : 0 ≤ c) (hcu : c ≤ 3/10) :
    20*(-2*(v-p)*x^2-2*v*y^2-2*v^2*j^2-2*c*x*y+v*y*x^2) ≤
    -20*(x^2+y^2+j^2) := by
  have hxy : -(2*x*y) ≤ x^2+y^2 := by nlinarith [sq_nonneg (x+y)]
  have hc := (mul_le_mul_of_nonneg_left hxy hcl).trans
    (mul_le_mul_of_nonneg_right hcu (add_nonneg (sq_nonneg x) (sq_nonneg y)))
  linarith only [mul_le_mul_of_nonneg_right h₁ (sq_nonneg x),
    mul_le_mul_of_nonneg_right h₂ (sq_nonneg y), mul_le_mul_of_nonneg_right h₃ (sq_nonneg j),
    mul_le_mul_of_nonneg_right h₄ (sq_nonneg x),hc,sq_nonneg x,sq_nonneg y]

theorem cold_dissipation {b : TailCoord} (hb : ‖b‖ ≤ 1/1000) :
    energySlopeAt b (coldField b) ≤ -20*tailEnergy b := by
  let x := b 0
  let y := b 1
  let j := b 2
  let v := 1+x
  let c := gammaG+v*(gammaG*freshEnergy)
  have hx := abs_le.mp ((pi_norm_le_iff_of_nonneg (show (0:ℝ) ≤ 1/1000 by norm_num)).mp hb 0)
  have hy := abs_le.mp ((pi_norm_le_iff_of_nonneg (show (0:ℝ) ≤ 1/1000 by norm_num)).mp hb 1)
  have hv : 99/100 ≤ v ∧ v ≤ 101/100 := by dsimp [v,x]; constructor <;> linarith
  obtain ⟨hvl,hvu⟩ := hv
  have hcl : 0 ≤ c := by dsimp only [c,gammaG,freshEnergy]; linarith only [hvl]
  have hcu : c ≤ 3/10 := by dsimp only [c,gammaG,freshEnergy]; linarith only [hvu]
  have hvy : v*y ≤ 1/100 := by
    have h := mul_le_mul_of_nonneg_left hy.2 ((show (0:ℝ) ≤ 99/100 by norm_num).trans hvl)
    change v*y ≤ v*(1/1000) at h
    linarith
  have ident : energySlopeAt b (coldField b) =
      20*(-2*(v-gammaG*freshEnergy)*x^2 - 2*v*y^2 - 2*v^2*j^2 - 2*c*x*y + v*y*x^2) := by
    simp [energySlopeAt,coldField,diffusivity,c,v,x,y,j]
    ring
  rw [ident]
  change _ ≤ -20*(x^2+y^2+j^2)
  apply energy_ineq _ _ _ _ _ _ _ _ _ hvy hcl hcu
  · unfold gammaG freshEnergy
    linarith only [hvl]
  · linarith only [hvl]
  · exact (show (1:ℝ) ≤ 2*(99/100:ℝ)^2 by norm_num).trans
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num) hvl 2) (by norm_num))

theorem tailEnergy_hasDerivWithinAt {u : ℝ → TailCoord} {D : Set ℝ} {t : ℝ} {f : TailCoord}
    (hu : HasDerivWithinAt u f D t) :
    HasDerivWithinAt (fun s => tailEnergy (u s)) (energySlopeAt (u t) f) D t := by
  have h := hasDerivWithinAt_pi.mp hu
  convert (((h 0).pow 2).add ((h 1).pow 2)).add ((h 2).pow 2) using 1
  unfold energySlopeAt
  ring

theorem cold_weighted_antitone {D : Set ℝ} (hD : Convex ℝ D) {u : ℝ → TailCoord}
    (hu : ∀ t ∈ D, HasDerivWithinAt u (coldField (u t)) D t)
    (hm : ∀ t ∈ D, ‖u t‖ ≤ 1/1000) :
    AntitoneOn (fun t => Real.exp (20*t)*tailEnergy (u t)) D := by
  let d := fun t => Real.exp (20*t)*20*tailEnergy (u t) +
    Real.exp (20*t)*energySlopeAt (u t) (coldField (u t))
  have hd (t) (ht : t ∈ D) : HasDerivWithinAt
      (fun t => Real.exp (20*t)*tailEnergy (u t)) (d t) D t := by
    have he := (((hasDerivAt_id t).const_mul 20).exp).hasDerivWithinAt (s := D)
    simpa [d,mul_one] using he.mul (tailEnergy_hasDerivWithinAt (hu t ht))
  apply antitoneOn_of_hasDerivWithinAt_nonpos hD (fun t ht => (hd t ht).continuousWithinAt)
    (fun t ht => (hd t (interior_subset ht)).mono interior_subset)
  intro t ht
  have h := mul_le_mul_of_nonneg_left (cold_dissipation (hm t (interior_subset ht)))
    (Real.exp_pos (20*t)).le
  dsimp only [d]
  linarith only [h]

end HopfSpec
