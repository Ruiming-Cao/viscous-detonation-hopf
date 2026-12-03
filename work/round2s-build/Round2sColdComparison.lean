import Round2rRightMarker
import HopfSpec.TubeJacobian
import HopfSpec.PhaseTubeField

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes
open private field_outer in PhaseTube.field_tube_bounds
open private small_ignition in PhaseTube.budget_field

def coldField (w : ProfilePoint) : ProfilePoint :=
  profileField leftParam w - ![0,0,0,rate leftParam * ignition leftParam (w 1) * w 2]

theorem cold_defect {w : ProfilePoint} (hot : w 1 ≤ 7/100)
    (box : dist w freshPoint ≤ 3/5) : ‖profileField leftParam w - coldField w‖ ≤ 1/10^200 := by
  have bound := small_ignition 694 (y:=w 1-freshEnergy) (by
    norm_num [freshEnergy]; linarith only [hot])
  rw [add_sub_cancel] at bound
  have hk := LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at hk
  have rk : |rate leftParam|≤10 := abs_le.mpr ⟨by linarith only [hk.1],by linarith only [hk.2]⟩
  have wc : |w 2-(1:ℝ)|≤3/5 := (dist_le_pi_dist w freshPoint 2).trans box
  have wz : |w 2|≤2 := abs_le.mpr ⟨by linarith only [(abs_le.mp wc).1],by linarith only [(abs_le.mp wc).2]⟩
  have src : |rate leftParam * ignition leftParam (w 1) * w 2|≤1/10^200 := by
    rw [abs_mul,abs_mul]
    exact (mul_le_mul (mul_le_mul rk bound (abs_nonneg _) (by norm_num)) wz (abs_nonneg _) (by positivity)).trans (by norm_num)
  rw [coldField,sub_sub_cancel]
  apply (pi_norm_le_iff_of_nonneg (by positivity : (0:ℝ)≤1/10^200)).mpr
  intro k
  fin_cases k
  · change ‖(0 : ℝ)‖ ≤ 1/10^200; norm_num
  · change ‖(0 : ℝ)‖ ≤ 1/10^200; norm_num
  · change ‖(0 : ℝ)‖ ≤ 1/10^200; norm_num
  · exact src

theorem actual_outer (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    dist (burntPoint+trajectory t x) freshPoint≤3/5 := by
  have w := last_four_window i hx ht
  have vv : 11/20≤(burntPoint+trajectory t x) 0 := w.1 0
  have vv' : (burntPoint+trajectory t x) 0≤11/10 := w.2 0
  have ee : 0≤(burntPoint+trajectory t x) 1 := w.1 1
  have ee' : (burntPoint+trajectory t x) 1≤8/25 := w.2 1
  have n : 49/50≤trajectory t x 2+trajectory t x 3 := w.1 2
  have n' : trajectory t x 2+trajectory t x 3≤51/50 := w.2 2
  have j : (-1:ℝ)/100≤trajectory t x 3 := w.1 3
  have j' : trajectory t x 3≤3/20 := w.2 3
  rw [dist_eq_norm]; apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤3/5)).mpr
  intro k
  fin_cases k
  · change |(burntPoint+trajectory t x) 0-1|≤3/5
    exact abs_le.mpr ⟨by linarith only [vv],by linarith only [vv']⟩
  · change |(burntPoint+trajectory t x) 1-freshEnergy|≤3/5
    unfold freshEnergy
    exact abs_le.mpr ⟨by linarith only [ee],by linarith only [ee']⟩
  · change |0+trajectory t x 2-1|≤3/5
    exact abs_le.mpr ⟨by linarith only [n,j'],by linarith only [n',j]⟩
  · change |0+trajectory t x 3-0|≤3/5
    exact abs_le.mpr ⟨by linarith only [j],by linarith only [j']⟩

theorem cold_comparison (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (p dp : ℝ → ProfilePoint)
    (hd : ∀ t∈Icc 0 (1/4:ℝ), HasDerivWithinAt p (dp t) (Icc 0 (1/4)) t)
    (box : ∀ t∈Icc 0 (1/4:ℝ), dist (p t) freshPoint≤3/5)
    (cool : ∀ t∈Icc 0 (1/4:ℝ), p t 1≤7/100)
    {ε δ : ℝ} (start : ‖burntPoint+x-p 0‖≤δ)
    (resid : ∀ t∈Icc 0 (1/4:ℝ), ‖dp t-coldField (p t)‖≤ε)
    {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    ‖burntPoint+trajectory t x-p t‖ ≤ gronwallBound δ 200 (ε+1/10^200) t := by
  let Y s := burntPoint+trajectory s x
  let z s := Y s-p s
  have val:=last_four_valid i hx
  have der (s : ℝ) (hs : s∈Icc 0 (1/4:ℝ)) :
      HasDerivWithinAt z (profileField leftParam (Y s)-dp s) (Icc 0 (1/4:ℝ)) s :=
    ((val.2.1 s hs).const_add burntPoint).sub (hd s hs)
  have est (s : ℝ) (hs : s∈Icc 0 (1/4:ℝ)) :
      ‖profileField leftParam (Y s)-dp s‖≤200*‖z s‖+(ε+1/10^200) := by
    have lip:= (field_outer (actual_outer i hx hs)).2 (p s) (box s hs)
    change ‖profileField leftParam (Y s)-profileField leftParam (p s)‖≤200*dist (Y s) (p s) at lip
    rw [dist_eq_norm] at lip
    have ce := cold_defect (cool s hs) (box s hs)
    have re := resid s hs
    rw [norm_sub_rev] at re
    calc _ ≤ ‖profileField leftParam (Y s)-profileField leftParam (p s)‖+
              ‖profileField leftParam (p s)-dp s‖ := by
              simpa only [dist_eq_norm] using (dist_triangle (profileField leftParam (Y s)) (profileField leftParam (p s)) (dp s)) 
         _ ≤ 200*‖z s‖+(‖profileField leftParam (p s)-coldField (p s)‖+‖coldField (p s)-dp s‖) :=
              add_le_add lip (by simpa only [dist_eq_norm] using (dist_triangle (profileField leftParam (p s)) (coldField (p s)) (dp s)))
         _ ≤ 200*‖z s‖+(ε+1/10^200) := by linarith only [ce,re]
  have ini : ‖z 0‖≤δ := by simpa only [z,Y,val.1] using start
  simpa only [sub_zero] using (norm_le_gronwallBound_of_norm_deriv_right_le
    (fun s hs => (der s hs).continuousWithinAt)
    (fun s hs => (der s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    ini (fun s hs => est s (Ico_subset_Icc_self hs)) t ht)

theorem cold_endpoint (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (p dp : ℝ → ProfilePoint)
    (hd : ∀ t∈Icc 0 (1/4:ℝ), HasDerivWithinAt p (dp t) (Icc 0 (1/4)) t)
    (box : ∀ t∈Icc 0 (1/4:ℝ), dist (p t) freshPoint≤3/5)
    (cool : ∀ t∈Icc 0 (1/4:ℝ), p t 1≤7/100)
    (start : ‖burntPoint+x-p 0‖≤1/10^50)
    (resid : ∀ t∈Icc 0 (1/4:ℝ), ‖dp t-coldField (p t)‖≤1/10^46) :
    ‖burntPoint+trajectory (1/4) x-p (1/4)‖≤1/10^21 := by
  have g := cold_comparison i hx p dp hd box cool start resid (right_mem_Icc.mpr (by norm_num))
  rw [gronwallBound_of_K_ne_0 (by norm_num : (200:ℝ)≠0)] at g
  have ex : Real.exp ((200:ℝ)*(1/4)) ≤ 10^24 := by
    have chk : expCheck (NonemptyInterval.pure 1) (igInterval (2:ℚ) 3) 1 6=true := by decide +kernel
    have h := (expCheck_sound chk (x:=((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).2
    norm_num [igInterval] at h
    rw [show (200:ℝ)*(1/4)=(50:ℕ)*1 by norm_num,Real.exp_nat_mul]
    exact (pow_le_pow_left₀ (Real.exp_pos _).le h 50).trans (by norm_num)
  linarith

#print axioms actual_outer
#print axioms cold_defect
#print axioms cold_endpoint
end HopfSpec.VolumeFlow
