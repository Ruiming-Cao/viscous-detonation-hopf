import Round2sPolyCore
import Round2sIgnitionFit

noncomputable section
open Set
namespace HopfSpec.PanelIgnition
open ColdPoly

def lower : List ℤ → ℤ
  | [] => 0
  | a::p => a-l1 p
def upper : List ℤ → ℤ
  | [] => 0
  | a::p => a+l1 p

/-- The temperature polynomial B represents energy minus freshEnergy. -/
def gap (B : List ℤ) := plus B [-(41*10^66)]
def defect (G E : List ℤ) :=
  plus (scale 2 (prod (prod G G) (diff E))) (scale (-5*D) (prod (diff G) E))

def hotCheck (B E : List ℤ) : Prop :=
  0<lower (gap B) ∧ upper (diff (gap B))≤0 ∧
  10^26*l1 (defect (gap B) E) ≤ 2*D*(lower (gap B))^2
def coldCheck (B E : List ℤ) : Prop :=
  40*upper (gap B)≤D ∧ 10^26*l1 E≤D
instance (B E : List ℤ) : Decidable (hotCheck B E) := inferInstanceAs (Decidable (_∧_))
instance (B E : List ℤ) : Decidable (coldCheck B E) := inferInstanceAs (Decidable (_∧_))

def scaled (p : List ℤ) (r : ℝ) : ℝ := val p r/(D:ℝ)
def leftValue (p : List ℤ) : ℝ := (ival p (-1):ℝ)/(D:ℝ)
def anchor (B E : List ℤ) : Prop :=
  |leftValue E-ignition leftParam (freshEnergy+leftValue B)|≤1/10^26

private theorem posD : (0:ℝ)<D := by norm_num [D]
private theorem limits (p : List ℤ) {r : ℝ} (hr : |r|≤1) :
    (lower p:ℝ)≤val p r ∧ val p r≤(upper p:ℝ) := by
  cases p with
  | nil => simp [lower,upper,val]
  | cons a p =>
    have h := (abs_mul r (val p r)).le.trans
      ((mul_le_mul_of_nonneg_right hr (abs_nonneg _)).trans (by simpa only [one_mul] using val_l1 p hr))
    have b := abs_le.mp h
    simp only [lower,upper,val,Int.cast_sub,Int.cast_add]
    constructor <;> linarith only [b.1,b.2]

private theorem gap_eq (B : List ℤ) (r : ℝ) :
    freshEnergy+scaled B r-ignitionTemp=scaled (gap B) r := by
  simp [gap,scaled,val_add,val,ignitionTemp,freshEnergy,D]; ring

private theorem residual_eq (G E : List ℤ) (r : ℝ) :
    (scaled G r)^2*scaled (diff E) r-leftParam*scaled (diff G) r*scaled E r =
      val (defect G E) r/(2*(D:ℝ)^3) := by
  simp [scaled,defect,val_add,val_scale,val_mul,leftParam,D]; ring

private theorem positive_gap {B E : List ℤ} (chk : hotCheck B E) {r : ℝ} (hr : |r|≤1) :
    0<scaled (gap B) r := by
  have p : (0:ℝ)<lower (gap B) := by exact_mod_cast chk.1
  exact div_pos (p.trans_le (limits (gap B) hr).1) posD

private theorem hot_defect {B E : List ℤ} (chk : hotCheck B E) {r : ℝ} (hr : |r|≤1) :
    |(scaled (gap B) r)^2*scaled (diff E) r-leftParam*scaled (diff (gap B)) r*scaled E r|
      ≤ 1/10^26*(scaled (gap B) r)^2 := by
  let G:=gap B
  have l : (0:ℝ)≤lower G := by exact_mod_cast chk.1.le
  have p := (limits G hr).1
  have s : (lower G:ℝ)^2 ≤ (val G r)^2 := by simpa only [pow_two] using mul_self_le_mul_self l p
  have ck : 10^26*(l1 (defect G E):ℝ) ≤ 2*(D:ℝ)*(lower G:ℝ)^2 := by exact_mod_cast chk.2.2
  have den : 0<2*(D:ℝ)^3 := mul_pos (by norm_num) (pow_pos posD _)
  rw [residual_eq,abs_div,abs_of_pos den]
  apply (div_le_iff₀ den).mpr
  change |val (defect G E) r|≤1/10^26*(val G r/(D:ℝ))^2*(2*(D:ℝ)^3)
  have eqn : 1/10^26*(val G r/(D:ℝ))^2*(2*(D:ℝ)^3) = (2*(D:ℝ)*(val G r)^2)/10^26 := by
    field_simp [posD.ne']; ring
  rw [eqn,le_div_iff₀ (by norm_num : (0:ℝ)<10^26),mul_comm]
  exact (mul_le_mul_of_nonneg_left (val_l1 (defect G E) hr) (by norm_num)).trans
    (ck.trans (mul_le_mul_of_nonneg_left s (mul_nonneg (by norm_num) posD.le)))

private theorem at_minus_one (p : List ℤ) : scaled p (-1) = leftValue p := by
  simp only [scaled,leftValue,←val_int,Int.cast_neg,Int.cast_one]

private theorem shift_deriv (p : List ℤ) (s : ℝ) :
    HasDerivAt (fun u => scaled p (u-1)) (scaled (diff p) (s-1)) s := by
  simpa only [scaled,Function.comp_def,id_eq,mul_one] using
    (((val_diff_deriv p (s-1)).comp s ((hasDerivAt_id s).sub_const 1)).div_const (D:ℝ))

/-- All derivatives and residuals here use the r coordinate, independent of panel width. -/
theorem hot_sound {B E : List ℤ} (chk : hotCheck B E) (ini : anchor B E)
    {r : ℝ} (hr : |r|≤1) :
    |scaled E r-ignition leftParam (freshEnergy+scaled B r)|≤1/10^25 := by
  let g s:=scaled (gap B) (s-1)
  let en s:=scaled E (s-1)
  have range s (hs : s∈Icc (0:ℝ) 2) : |s-1|≤1 := by
    apply abs_le.mpr; constructor <;> linarith only [hs.1,hs.2]
  have hot q (hq : |q|≤1) : ignition leftParam (freshEnergy+scaled B q) =
      Real.exp (-leftParam/scaled (gap B) q) := by
    have hg := positive_gap chk hq
    rw [←gap_eq] at hg
    rw [ignition,if_pos (sub_pos.mp hg),gap_eq]
  have initial : |en 0-Real.exp (-leftParam/g 0)|≤1/10^26 := by
    simp only [en,g,zero_sub]
    rw [←hot (-1) (by norm_num),at_minus_one,at_minus_one]
    exact ini
  have dg s (hs : s∈Ioo (0:ℝ) 2) : scaled (diff (gap B)) (s-1)≤0 := by
    apply div_nonpos_of_nonpos_of_nonneg _ posD.le
    apply (limits _ (range _ (Ioo_subset_Icc_self hs))).2.trans
    exact_mod_cast chk.2.1
  have rr : r+1∈Icc (0:ℝ) 2 := by
    constructor <;> linarith only [(abs_le.mp hr).1,(abs_le.mp hr).2]
  have est := IgnitionFit.decreasing_gap (g:=g) (E:=en) (H:=2) (a:=leftParam)
    (ε:=1/10^26) (by norm_num) (by norm_num [leftParam]) (by norm_num)
    (fun s _ => (shift_deriv (gap B) s).hasDerivWithinAt) (fun s _ => (shift_deriv E s).hasDerivWithinAt)
    (fun s hs => positive_gap chk (range s hs)) dg
    (fun s hs => hot_defect chk (range s (Ioo_subset_Icc_self hs))) initial rr
  simp only [g,en,add_sub_cancel_right] at est
  rw [hot r hr]
  exact est.trans (by linarith only [rr.2])

private theorem small_ignition {T : ℝ} (h : T-ignitionTemp≤1/40) :
    0 ≤ ignition leftParam T ∧ ignition leftParam T≤1/10^30 := by
  unfold ignition
  split_ifs with hot
  · refine ⟨(Real.exp_pos _).le,?_⟩
    have ex : -leftParam/(T-ignitionTemp) ≤ -100 := by
      apply (div_le_iff₀ (sub_pos.mpr hot)).mpr
      unfold leftParam; linarith only [h]
    apply (Real.exp_le_exp.mpr ex).trans
    rw [Real.exp_neg,one_div]
    apply (inv_le_inv₀ (Real.exp_pos _) (by norm_num : (0:ℝ)<10^30)).mpr
    have h₂ : (2:ℝ)≤Real.exp 1 := by linarith only [Real.add_one_le_exp (1:ℝ)]
    have eqn : Real.exp 100=(Real.exp 1)^100 := by
      simpa only [Nat.cast_ofNat,mul_one,one_mul] using Real.exp_nat_mul 1 100
    rw [eqn]
    exact (by norm_num : (10:ℝ)^30≤2^100).trans (pow_le_pow_left₀ (by norm_num) h₂ 100)
  · norm_num

theorem cold_sound {B E : List ℤ} (chk : coldCheck B E) {r : ℝ} (hr : |r|≤1) :
    |scaled E r-ignition leftParam (freshEnergy+scaled B r)|≤1/10^25 := by
  have g : freshEnergy+scaled B r-ignitionTemp≤1/40 := by
    rw [gap_eq]; apply (div_le_iff₀ posD).mpr
    have h : 40*(upper (gap B):ℝ)≤D := by exact_mod_cast chk.1
    linarith only [h,(limits (gap B) hr).2]
  have v : |scaled E r|≤1/10^26 := by
    rw [scaled,abs_div,abs_of_pos posD]; apply (div_le_iff₀ posD).mpr
    have h : 10^26*(l1 E:ℝ)≤D := by exact_mod_cast chk.2
    linarith only [h,val_l1 E hr]
  have h := small_ignition g
  rw [sub_eq_add_neg]
  apply (abs_add_le _ _).trans
  rw [abs_neg,abs_of_nonneg h.1]; linarith only [v,h.2]

#print axioms hot_sound
#print axioms cold_sound
end HopfSpec.PanelIgnition
