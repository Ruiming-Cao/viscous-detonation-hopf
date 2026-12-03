import Round2tCore
import Round2sPhysicalRate

noncomputable section
open Set Metric
namespace HopfSpec.HotPoly
open ColdPoly hiding Curve errA errB errJ endpointQ

def arg (t : ℝ) := 128*t-1
def value (p : List ℤ) (t : ℝ) := val p (arg t)/(D:ℝ)
def speed (p : List ℤ) (t : ℝ) := val (diff p) (arg t)*128/(D:ℝ)
def point (c : Curve) (t : ℝ) : ProfilePoint :=
  ![1+value c.a t,freshEnergy+value c.b t,1+value c.n t-value c.j t,value c.j t]
def slope (c : Curve) (t : ℝ) : ProfilePoint :=
  ![speed c.a t,speed c.b t,speed c.n t-speed c.j t,speed c.j t]

theorem arg_bound {t : ℝ} (ht : t∈Icc 0 (1/64)) : |arg t|≤1 := by
  unfold arg; apply abs_le.mpr; constructor <;> linarith only [ht.1,ht.2]

private theorem value_deriv (p : List ℤ) (t : ℝ) : HasDerivAt (value p) (speed p t) t := by
  have g := (((hasDerivAt_id t).const_mul 128).sub_const 1)
  have h := ((val_diff_deriv p (arg t)).comp t g).div_const (D:ℝ)
  simpa only [arg,value,speed,Function.comp_def,id_eq,mul_one] using h

theorem point_deriv (c : Curve) (t : ℝ) : HasDerivAt (point c) (slope c t) t := by
  apply hasDerivAt_pi.mpr; intro k; fin_cases k
  · exact (value_deriv c.a t).const_add 1
  · exact (value_deriv c.b t).const_add freshEnergy
  · exact ((value_deriv c.n t).const_add 1).sub (value_deriv c.j t)
  · exact value_deriv c.j t

theorem end_value (c : Curve) (r : ℤ) (t : ℝ) (h : arg t=(r:ℝ)) :
    point c t=Round2sNodes.realVec (endpointQ c r) := by
  funext k; fin_cases k <;> simp [Round2sNodes.realVec,point,value,endpointQ,h,val_int,freshEnergy]

private theorem band_bound {p : List ℤ} {lo hi m : ℤ} (h : band p lo hi m) (hm : 0<m)
    {t : ℝ} (ht : t∈Icc 0 (1/64)) :
    (lo:ℝ)/m≤value p t ∧ value p t≤(hi:ℝ)/m := by
  have osc : |val p (arg t)-(p.headD 0:ℝ)| ≤ (l1 p.tail:ℝ) := by
    cases p with
    | nil => simp [val,l1]
    | cons a q =>
      simp only [val,List.headD_cons,List.tail_cons,add_sub_cancel_left,abs_mul]
      exact ((mul_le_mul_of_nonneg_right (arg_bound ht) (abs_nonneg _)).trans
        (by simpa only [one_mul] using val_l1 q (arg_bound ht)))
  have lo' : (lo:ℝ)*D≤(m:ℝ)*((p.headD 0:ℝ)-(l1 p.tail:ℝ)) := by exact_mod_cast h.1
  have hi' : (m:ℝ)*((p.headD 0:ℝ)+(l1 p.tail:ℝ))≤(hi:ℝ)*D := by exact_mod_cast h.2
  have m' : (0:ℝ)<m := by exact_mod_cast hm
  have D' : (0:ℝ)<D := by norm_num [D]
  have b := abs_le.mp osc
  have low : (p.headD 0:ℝ)-l1 p.tail≤val p (arg t) := by linarith only [b.1]
  have high : val p (arg t)≤(p.headD 0:ℝ)+l1 p.tail := by linarith only [b.2]
  constructor
  · apply (div_le_div_iff₀ m' D').mpr
    linarith only [lo',mul_le_mul_of_nonneg_left low m'.le]
  · apply (div_le_div_iff₀ D' m').mpr
    linarith only [hi',mul_le_mul_of_nonneg_left high m'.le]

theorem physical_window {c : Curve} (hc : DataOK c) {t : ℝ} (ht : t∈Icc 0 (1/64)) :
    VolumeFlow.InPhysicalWindow (point c t) := by
  obtain ⟨_,_,_,_,a,b,n,j⟩ := hc
  have av := band_bound a (by decide) ht
  have bv := band_bound b (by decide) ht
  have nv := band_bound n (by decide) ht
  have jv := band_bound j (by decide) ht
  norm_num at av bv nv jv
  unfold VolumeFlow.InPhysicalWindow
  simp [point,freshEnergy]
  exact ⟨⟨by linarith only [av.1],by linarith only [av.2]⟩,
    ⟨by linarith only [bv.1],by linarith only [bv.2]⟩,
    ⟨by linarith only [nv.1],by linarith only [nv.2]⟩,
    ⟨by linarith only [jv.1],by linarith only [jv.2]⟩⟩

private theorem residual_coords (c : Curve) (t : ℝ) (hv : 0<point c t 0) :
    slope c t - VolumeFlow.fittedField (RateAudit.rateMid:ℝ) (value c.e t) (point c t) =
      ![val (errA c) (arg t)/(den:ℝ),val (errB c) (arg t)/(den:ℝ),
        val (errZ c) (arg t)/(den:ℝ),val (errJ c) (arg t)/(den:ℝ)] := by
  rw [VolumeFlow.fittedField,VolumeFlow.coldField,profileField_eq_components leftParam hv.ne']
  ext k; fin_cases k <;>
    simp [point,slope,value,speed,errA,errB,errZ,errJ,flux,val_add,val_mul,val_scale,val,den,denom,
      rateNum,RateAudit.rateMid,gasMomentum,gasEnergy,diffusivity,gammaG,freshEnergy,heat] <;>
    norm_num [D] <;> ring

private theorem small_bound {p : List ℤ} (hp : small p) {t : ℝ} (ht : t∈Icc 0 (1/64)) :
    |val p (arg t)/(den:ℝ)|≤1/(2*10^24) := by
  have h : (2*10^24:ℝ)*(l1 p:ℝ)≤den := by exact_mod_cast hp
  have pos : (0:ℝ)<den := by norm_num [den,denom,D]
  rw [abs_div,abs_of_pos pos]
  apply (div_le_iff₀ pos).mpr
  apply (val_l1 p (arg_bound ht)).trans
  linarith only [h]

theorem fitted_residual {c : Curve} (hc : DataOK c) {t : ℝ} (ht : t∈Icc 0 (1/64)) :
    ‖slope c t-VolumeFlow.fittedField (RateAudit.rateMid:ℝ) (value c.e t) (point c t)‖≤1/(2*10^24) := by
  have v := (physical_window hc ht).1.1
  rw [residual_coords c t (by linarith only [v])]
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤1/(2*10^24))).mpr
  intro k; fin_cases k
  · exact small_bound hc.1 ht
  · exact small_bound hc.2.1 ht
  · exact small_bound hc.2.2.1 ht
  · exact small_bound hc.2.2.2.1 ht

theorem true_residual {c : Curve} (hc : DataOK c) {t : ℝ} (ht : t∈Icc 0 (1/64))
    (chem : |value c.e t-ignition leftParam ((point c t) 1)|≤1/10^25) :
    ‖slope c t-profileField leftParam (point c t)‖≤5/10^24 := by
  have chem' : |ignition leftParam ((point c t) 1)-value c.e t|≤1/10^25 := by
    rwa [abs_sub_comm]
  have fit := VolumeFlow.hot_fitted_defect (physical_window hc ht) RateAudit.calibrated_rate chem'
  rw [norm_sub_rev] at fit
  have tri := dist_triangle (slope c t) (VolumeFlow.fittedField (RateAudit.rateMid:ℝ) (value c.e t) (point c t))
    (profileField leftParam (point c t))
  simp only [dist_eq_norm] at tri
  linarith only [tri,fit,fitted_residual hc ht]
#print axioms point_deriv
#print axioms end_value
#print axioms physical_window
#print axioms fitted_residual
#print axioms true_residual
end HopfSpec.HotPoly
