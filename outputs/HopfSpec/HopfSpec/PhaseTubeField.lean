import HopfSpec.PhasePolynomial

noncomputable section
open Set Metric
namespace HopfSpec.PhaseTube

def chart (u : ProfilePoint) : ProfilePoint := ![1+u 0,freshEnergy+u 1,1+u 3/10-u 2,u 2]
def chem (u : ProfilePoint) := rate leftParam * ignition leftParam (freshEnergy+u 1)*(1+u 3/10-u 2)
def actual (u : ProfilePoint) : ProfilePoint := core u + ![0,0,-chem u,-10*chem u]

theorem chart_deriv {u : ℝ → ProfilePoint} {D : Set ℝ} {t : ℝ}
    (du : HasDerivWithinAt u (actual (u t)) D t) (vol : 0<1+u t 0) :
    HasDerivWithinAt (fun s => chart (u s)) (-profileField leftParam (chart (u t))) D t := by
  rw [profileField_eq_components _ vol.ne']
  apply hasDerivWithinAt_pi.mpr
  have dd := hasDerivWithinAt_pi.mp du
  intro i
  fin_cases i
  · convert (dd 0).const_add 1 using 1
    simp [gasMomentum,chart,actual,core,diffusivity,gammaG,freshEnergy]; ring
  · convert (dd 1).const_add freshEnergy using 1
    simp [gasEnergy,chart,actual,core,diffusivity,gammaG,freshEnergy,heat,Matrix.cons_val_three]; ring
  · convert (((dd 3).div_const 10).const_add 1).sub (dd 2) using 1
    simp [actual,core,chart,Matrix.cons_val_two,Matrix.cons_val_three,diffusivity]; ring
  · convert dd 2 using 1
    simp [actual,core,chart,chem,Matrix.cons_val_two,Matrix.cons_val_three,diffusivity]; ring

def rQ (d : Row) : ℚ := (d.radius:ℚ)/den
def sizeQ (d : Row) (p : Poly) : ℚ := (mag p:ℚ)/den+rQ d
def kQ (d : Row) : ℚ :=
  let X := sizeQ d d.x
  let Y := sizeQ d d.y
  let J := sizeQ d d.j
  max (max (24+40*X) ((1+X)*(22+20*X)+20*Y+X+10*X^2+2*rQ d))
    (20*(1+X)^2+40*(1+X)*J)
def srcQ (d : Row) : ℚ := 120*(1+rQ d/10+sizeQ d d.j)/(27/10)^d.exponent
def defectQ (d : Row) : ℚ := (residMax d:ℚ)/common
def speedQ (d : Row) : ℚ := kQ d*rQ d+defectQ d+10*srcQ d
def topQ (d : Row) : ℚ := ((d.y.headD 0+mag d.y.tail:ℤ):ℚ)/den+rQ d-41/10000
def checked (d : Row) : Bool := decide (0<d.invStep ∧ 0≤d.entry ∧ d.entry≤d.radius ∧
    (d.exponent:ℚ)*topQ d ≤ 5/2 ∧ (d.entry:ℚ)/den+speedQ d/d.invStep ≤ rQ d)

private theorem magnitude (p : Poly) {s : ℝ} (hs : s ∈ Icc 0 1) :
    |val p s/(den:ℝ)| ≤ (((mag p:ℚ)/den:ℚ):ℝ) := by
  push_cast
  rw [abs_div,abs_of_pos (by norm_num [den] : (0:ℝ)<den)]
  exact div_le_div_of_nonneg_right (val_bound p hs) (by norm_num [den])

private theorem small_ignition (n : ℕ) {y : ℝ} (hy : (n:ℝ)*(y-41/10000) ≤ 5/2) :
    |ignition leftParam (freshEnergy+y)| ≤ 1/(27/10:ℝ)^n := by
  rw [ignition]
  split_ifs with h
  · have pos : 0 < freshEnergy+y-ignitionTemp := sub_pos.mpr h
    have hx : -leftParam/(freshEnergy+y-ignitionTemp) ≤ -(n:ℝ) := by
      apply (div_le_iff₀ pos).2
      unfold leftParam freshEnergy ignitionTemp
      linarith only [hy]
    have ex : (27/10:ℝ) ≤ Real.exp 1 := by
      have chk : expCheck (NonemptyInterval.pure 1) (igInterval (27/10) 3) 1 6=true := by decide +kernel
      have e := (expCheck_sound chk (x := ((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).1
      norm_num [igInterval] at e
      exact e
    rw [abs_of_pos (Real.exp_pos _)]
    apply (Real.exp_le_exp.mpr hx).trans
    rw [Real.exp_neg,←one_div]
    apply one_div_le_one_div_of_le (by positivity)
    simpa using pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 27/10) ex n
  · simp; positivity

private theorem prodB {a b A B : ℝ} (ha : |a|≤A) (hb : |b|≤B) : |a*b|≤A*B := by
  rw [abs_mul]; exact mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)
private theorem dprod {a b c d A B C D : ℝ} (ha : |a|≤A) (hd : |d|≤D)
    (hab : |a-b|≤B) (hcd : |c-d|≤C) : |a*c-b*d|≤A*C+B*D := by
  rw [show a*c-b*d=a*(c-d)+(a-b)*d by ring]
  exact (abs_add_le ..).trans (add_le_add (prodB ha hcd) (prodB hab hd))

theorem core_difference {p u : ProfilePoint} {r X Y J : ℝ} (delta : ∀ i, |u i-p i|≤r)
    (x : |u 0|≤X) (px : |p 0|≤X) (py : |p 1|≤Y) (pj : |p 2|≤J) (zero : p 3=0) :
    ∀ i, |core u i-core p i| ≤
      max (max (24+40*X) ((1+X)*(22+20*X)+20*Y+X+10*X^2+2*r))
      (20*(1+X)^2+40*(1+X)*J)*r := by
  have hr : 0≤r := (abs_nonneg _).trans (delta 0)
  have xx := dprod x px (delta 0) (delta 0)
  have v {w : ℝ} (hw : |w|≤X) : |1+w|≤1+X := (abs_add_le ..).trans (by simpa using add_le_add_left hw 1)
  have dv : |(1+u 0)-(1+p 0)|≤r := by simpa using delta 0
  have v2 := dprod (v x) (v px) dv dv
  let g (b : ProfilePoint) := 20*b 1+(623/2500)*b 0-10*(b 0*b 0)+(31/25)*b 3
  have gdiff : |g u-g p|≤(22+20*X)*r := by
    have a := abs_le.mp (delta 1)
    have b := abs_le.mp (delta 0)
    have c := abs_le.mp (delta 3)
    have d := abs_le.mp xx
    dsimp [g]; apply abs_le.mpr
    constructor <;> linarith only [a.1,a.2,b.1,b.2,c.1,c.2,d.1,d.2,hr]
  have gb : |g p|≤20*Y+X+10*X^2+2*r := by
    have h := abs_le.mp (prodB px px)
    dsimp [g]; rw [zero]; apply abs_le.mpr
    constructor <;> linarith only [(abs_le.mp px).1,(abs_le.mp px).2,(abs_le.mp py).1,
      (abs_le.mp py).2,h.1,h.2,(abs_nonneg _).trans px,hr]
  intro i
  fin_cases i
  · apply le_trans _ (mul_le_mul_of_nonneg_right ((le_max_left ..).trans (le_max_left ..)) hr)
    change |(49377/2500)*u 0+4*u 1+20*u 0*u 0-((49377/2500)*p 0+4*p 1+20*p 0*p 0)|≤_
    apply abs_le.mpr
    constructor <;> linarith only [(abs_le.mp (delta 0)).1,(abs_le.mp (delta 0)).2,
      (abs_le.mp (delta 1)).1,(abs_le.mp (delta 1)).2,(abs_le.mp xx).1,(abs_le.mp xx).2,hr]
  · apply le_trans _ (mul_le_mul_of_nonneg_right ((le_max_right ..).trans (le_max_left ..)) hr)
    have h := dprod (v x) gb dv gdiff
    dsimp [g] at h
    change |(1+u 0)*_-(1+p 0)*_|≤_
    convert h using 1
    · congr 1; ring
    · ring
  · apply le_trans _ (mul_le_mul_of_nonneg_right (le_max_right ..) hr)
    have h := dprod (prodB (v x) (v x)) pj v2 (delta 2)
    change |20*(1+u 0)^2*u 2-20*(1+p 0)^2*p 2|≤_
    apply abs_le.mpr
    constructor <;> linarith only [(abs_le.mp h).1,(abs_le.mp h).2]
  · change |(0:ℝ)-0|≤_
    rw [sub_self,abs_zero]
    apply mul_nonneg _ hr
    exact (by linarith only [(abs_nonneg _).trans x] : 0≤24+40*X).trans ((le_max_left ..).trans (le_max_left ..))

theorem defect_bound (d : Row) {s : ℝ} (hs : s ∈ Icc 0 1) (i : Fin 4) :
    |core (path d s) i-(d.invStep:ℝ)*velocity d s i| ≤ (defectQ d:ℝ) := by
  rw [residual_identity,abs_div,abs_of_pos (by norm_num [common,den] : (0:ℝ)<common)]
  unfold defectQ
  push_cast
  apply div_le_div_of_nonneg_right _ (by norm_num [common,den])
  refine (val_bound _ hs).trans ?_
  have h : mag (residual d i) ≤ residMax d := by
    fin_cases i
    · exact (le_max_left ..).trans (le_max_left ..)
    · exact (le_max_right ..).trans (le_max_left ..)
    · exact le_max_right .. 
    · have nonneg (p : Poly) : 0≤mag p := by
        induction p with
        | nil => rfl
        | cons a p ih => exact add_nonneg (abs_nonneg _) ih
      exact (nonneg _).trans (le_max_right ..)
  exact_mod_cast h

theorem budget_field {d : Row} (hc : checked d=true) {s : ℝ} (hs : s ∈ Icc 0 1)
    {u : ProfilePoint} (hu : ‖u-path d s‖ ≤ (rQ d:ℝ)) :
    ‖actual u-(d.invStep:ℝ) • velocity d s‖ ≤ (speedQ d:ℝ) := by
  obtain ⟨_,he,hr,hn,_⟩ := of_decide_eq_true hc
  have rpos : 0≤(rQ d:ℝ) := by
    unfold rQ; push_cast; exact div_nonneg (by exact_mod_cast he.trans hr) (by norm_num [den])
  let p := path d s
  have dp (i : Fin 4) : |u i-p i|≤(rQ d:ℝ) := (norm_le_pi_norm (u-p) i).trans hu
  have pm (i : Fin 4) : |p i|≤((mag (pol d i):ℚ)/den:ℚ) := magnitude _ hs
  have small (i : Fin 4) : |p i|≤(sizeQ d (pol d i):ℝ) := by
    unfold sizeQ; rw [Rat.cast_add]; linarith only [pm i,rpos]
  have large (i : Fin 4) : |u i|≤(sizeQ d (pol d i):ℝ) := by
    unfold sizeQ; rw [Rat.cast_add]
    have tri := abs_add_le (u i-p i) (p i)
    rw [sub_add_cancel] at tri
    linarith only [dp i,pm i,tri]
  have pzero : p 3=0 := by simp [p,path,pol,val,Matrix.cons_val_three]
  have coreB := core_difference dp (large 0) (small 0) (small 1) (small 2) pzero
  have cb (i : Fin 4) : |core u i-core p i|≤(kQ d:ℝ)*(rQ d:ℝ) := by
    unfold kQ
    push_cast
    exact coreB i
  have hi := (abs_le.mp (val_tail d.y hs)).2
  have py : p 1=val d.y s/(den:ℝ) := rfl
  have yh : u 1-41/10000 ≤ (topQ d:ℝ) := by
    unfold topQ; push_cast
    have ddy := (abs_le.mp (dp 1)).2
    rw [py] at ddy
    norm_num [den,List.headD] at hi ddy ⊢
    linarith only [ddy,hi]
  have nh := Rat.cast_le (K := ℝ) |>.mpr hn
  push_cast at nh
  have ig := small_ignition d.exponent ((mul_le_mul_of_nonneg_left yh (Nat.cast_nonneg _)).trans nh)
  have flux : |1+u 3/10-u 2| ≤ 1+(rQ d:ℝ)/10+(sizeQ d d.j:ℝ) := by
    have d3 := dp 3
    rw [pzero,sub_zero] at d3
    have d2 : |u 2|≤(sizeQ d d.j:ℝ) := large 2
    apply abs_le.mpr
    constructor <;> linarith only [(abs_le.mp d3).1,(abs_le.mp d3).2,(abs_le.mp d2).1,(abs_le.mp d2).2]
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have rk : |rate leftParam|≤120 := by
    rw [abs_of_nonneg (by linarith only [(calibrated_rate_bounds ha).1])]
    exact base_rate_upper
  have cq : |chem u|≤(srcQ d:ℝ) := by
    unfold srcQ chem; push_cast
    exact (prodB (prodB rk ig) flux).trans_eq (by ring)
  have sq : 0≤(srcQ d:ℝ) := (abs_nonneg _).trans cq
  have main (i : Fin 4) : |core u i-(d.invStep:ℝ)*velocity d s i|≤(kQ d:ℝ)*(rQ d:ℝ)+(defectQ d:ℝ) := by
    have h := abs_add_le (core u i-core p i) (core p i-(d.invStep:ℝ)*velocity d s i)
    rw [sub_add_sub_cancel] at h
    exact h.trans (add_le_add (cb i) (defect_bound d hs i))
  have bound (i : Fin 4) : |actual u i-(d.invStep:ℝ)*velocity d s i|≤(speedQ d:ℝ) := by
    unfold speedQ; push_cast
    have b := abs_le.mp (main i)
    have c := abs_le.mp cq
    fin_cases i <;> simp [actual,Matrix.cons_val_two,Matrix.cons_val_three] at b ⊢ <;>
      apply abs_le.mpr <;> constructor <;> linarith only [b.1,b.2,c.1,c.2,sq]
  exact (pi_norm_le_iff_of_nonneg ((abs_nonneg _).trans (bound 0))).2 bound

end HopfSpec.PhaseTube
