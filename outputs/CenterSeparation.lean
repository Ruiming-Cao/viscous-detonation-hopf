import CenterData
import PhaseNormalTube

noncomputable section
open Set Metric
namespace HopfSpec.ShootingCenter
open PhaseTube PhaseNormal

def label : TailCoord := fun k => (labelQ k : ℝ)
def archived : ProfilePoint := fun k => (rawQ k : ℝ)

private def qval : Poly → ℚ → ℚ
  | [], _ => 0
  | a::p, q => a+q*qval p q

private theorem val_cast (p : Poly) (q : ℚ) : val p (q:ℝ)=(qval p q:ℝ) := by
  induction p with
  | nil => simp [val,qval]
  | cons a p ih => simp [val,qval,ih]

private theorem pos_mono {p : Poly} (hp : ∀ a∈p, (0:ℤ)≤a) {x y : ℝ}
    (hx : 0≤x) (hxy : x≤y) : 0≤val p x ∧ val p x≤val p y := by
  induction p with
  | nil => simp [val]
  | cons a p ih =>
    obtain ⟨nn,le⟩ := ih (fun b hb => hp _ (List.mem_cons_of_mem _ hb))
    have ha : (0:ℝ)≤a := Int.cast_nonneg.mpr (hp a List.mem_cons_self)
    exact ⟨add_nonneg ha (mul_nonneg hx nn),
      add_le_add_left (mul_le_mul hxy le nn (hx.trans hxy)) _⟩

/-- The recorded floating-point spline is evaluated as an exact rational cubic.
Projecting its endpoint onto the exact terminal plane changes only fuel. -/
theorem projection_error :
    freshChart label 0=archived 0 ∧ freshChart label 1=archived 1 ∧
    freshChart label 3=archived 3 ∧
    17/10^18 ≤ archived 2-freshChart label 2 ∧ archived 2-freshChart label 2 ≤ 18/10^18 := by
  have hr : (17/10^18:ℚ)≤rawQ 2+rawQ 3-1 ∧ rawQ 2+rawQ 3-1≤18/10^18 := by decide +kernel
  have a := Rat.cast_le (K:=ℝ) |>.mpr hr.1
  have b := Rat.cast_le (K:=ℝ) |>.mpr hr.2
  push_cast at a b
  change 1+((rawQ 0-1:ℚ):ℝ) = _ ∧ freshEnergy+((rawQ 1-623/10000:ℚ):ℝ) = _ ∧
    (rawQ 3:ℝ)=_ ∧ _ ≤ (rawQ 2:ℝ)-(1-(rawQ 3:ℝ)) ∧ (rawQ 2:ℝ)-(1-(rawQ 3:ℝ)) ≤ _
  unfold archived freshEnergy
  push_cast
  exact ⟨by ring,by ring,rfl,by linarith only [a],by linarith only [b]⟩

private def splitQ : ℚ := 1281184/10^7

/-- At the same physical time one past the marker, no member of the previously
certified fixed-flux family can realize both archived free coordinates. -/
theorem old_family_separated {c : CutoffPoint} (hc : c∈selectedBox)
    {W : ℝ → ProfilePoint} {s : ℝ} (hs : s∈Ioo (-(501/500):ℝ) (-1))
    (anchor : W 0=coldSlice reverseColdFlux c)
    (ode : ∀ t ∈ Ici (-(501/500):ℝ), HasDerivWithinAt W (profileField leftParam (W t))
        (Ici (-(501/500))) t) :
    (2/10^17:ℝ) ≤ dist (W (s+1)) (freshChart label) := by
  obtain ⟨u,eqn,tube⟩ := (physical_tube hc hs anchor ode).2
  let r := -(s+1)
  have part : r∈Icc (clock 0) (clock (0+1)) := by
    norm_num [clock,r]; constructor <;> linarith only [hs.1,hs.2]
  have eqw := eqn (show s+1∈Icc s 0 from ⟨by linarith,by linarith only [hs.2]⟩)
  rw [eqw]
  let d := row 0
  have width : d.invStep=200 := by decide +kernel
  have bd := tube 0 (by decide) r part
  change ‖u r-path d ((r-clock 0)*d.invStep)‖≤(rQ d:ℝ) at bd
  rw [width] at bd
  norm_num [clock] at bd
  have q0 : 0≤r*200 := mul_nonneg (by simpa [clock] using part.1) (by norm_num)
  have sp : (0:ℝ)≤(splitQ:ℝ) := by norm_num [splitQ]
  have hp : (0:ℝ)<den := by norm_num [den]
  by_cases h : r*200≤(splitQ:ℝ)
  · have coeff : ∀ a∈d.j, (0:ℤ)≤a := by decide +kernel
    have ev := div_le_div_of_nonneg_right (pos_mono coeff q0 h).2 hp.le
    rw [val_cast] at ev
    have raw : qval d.j splitQ/(den:ℚ)+rQ d+2/10^17≤rawQ 3 := by decide +kernel
    have comp := Rat.cast_le (K:=ℝ) |>.mpr raw
    push_cast at comp
    have err := (norm_le_pi_norm (u r-path d (r*200)) 2).trans bd
    change |u r 2-val d.j (r*200)/den|≤_ at err
    have sep : 2/10^17 ≤ |u r 2-(rawQ 3:ℝ)| :=
      (show 2/10^17 ≤ -(u r 2-(rawQ 3:ℝ)) by linarith only [ev,comp,(abs_le.mp err).2]).trans (neg_le_abs _)
    exact sep.trans (dist_le_pi_dist (chart (u r)) (freshChart label) 3)
  · have coeff : ∀ a∈d.y, (0:ℤ)≤a := by decide +kernel
    have ev := div_le_div_of_nonneg_right (pos_mono coeff sp (le_of_not_ge h)).2 hp.le
    rw [val_cast] at ev
    have raw : rawQ 1+2/10^17≤623/10000+qval d.y splitQ/(den:ℚ)-rQ d := by decide +kernel
    have comp := Rat.cast_le (K:=ℝ) |>.mpr raw
    push_cast at comp
    have err := (norm_le_pi_norm (u r-path d (r*200)) 1).trans bd
    change |u r 1-val d.y (r*200)/den|≤_ at err
    have sep : 2/10^17 ≤ |freshEnergy+u r 1-(rawQ 1:ℝ)| :=
      (show 2/10^17 ≤ freshEnergy+u r 1-(rawQ 1:ℝ) by
        unfold freshEnergy; linarith only [ev,comp,(abs_le.mp err).1]).trans (le_abs_self _)
    have b := dist_le_pi_dist (chart (u r)) (freshChart label) 1
    rw [projection_error.2.1] at b
    exact sep.trans b

#print axioms projection_error
#print axioms old_family_separated
end HopfSpec.ShootingCenter
