import Round2sPolyCore
import Round2sColdComparison

noncomputable section
open Set Metric
namespace HopfSpec.ColdPoly

private def scaled (p : List ℤ) (t : ℝ) := val p (8*t-1)/(D:ℝ)
private def speed (p : List ℤ) (t : ℝ) := val (diff p) (8*t-1)*8/(D:ℝ)
private theorem posD : (0:ℝ)<D := by norm_num [D]
private theorem posDen : (0:ℝ)<denom := by norm_num [denom,D]

/-- Polynomial trial orbit in physical (v,e,z,j) coordinates. -/
def point (c : Curve) (t : ℝ) : ProfilePoint :=
  ![1+scaled c.a t,freshEnergy+scaled c.b t,1+(c.n:ℝ)/D-scaled c.j t,scaled c.j t]
def slope (c : Curve) (t : ℝ) : ProfilePoint :=
  ![speed c.a t,speed c.b t,-speed c.j t,speed c.j t]

private theorem scaled_deriv (p : List ℤ) (t : ℝ) : HasDerivAt (scaled p) (speed p t) t := by
  have g := (((hasDerivAt_id t).const_mul 8).sub_const 1)
  have h := ((val_diff_deriv p (8*t-1)).comp t g).div_const (D:ℝ)
  simpa only [scaled,speed,Function.comp_def,id_eq,mul_one] using h

theorem point_deriv (c : Curve) (t : ℝ) : HasDerivAt (point c) (slope c t) t := by
  apply hasDerivAt_pi.mpr; intro k; fin_cases k
  · exact (scaled_deriv c.a t).const_add 1
  · exact (scaled_deriv c.b t).const_add freshEnergy
  · simpa only [sub_eq_add_neg] using (scaled_deriv c.j t).neg.const_add (1+(c.n:ℝ)/D)
  · exact scaled_deriv c.j t

theorem point_endpoint (c : Curve) (r : ℤ) (t : ℝ) (h : 8*t-1=(r:ℝ)) (k : Fin 4) :
    point c t k=(endpointQ c r k:ℝ) := by
  fin_cases k <;> simp [point,scaled,endpointQ,h,val_int,freshEnergy]

private theorem interval_arg {t : ℝ} (ht : t∈Icc 0 (1/4)) : |8*t-1|≤1 := by
  apply abs_le.mpr; constructor <;> linarith only [ht.1,ht.2]

private theorem scaled_bound {p : List ℤ} {t b : ℝ} (ht : t∈Icc 0 (1/4))
    (hp : (l1 p:ℝ)≤b*(D:ℝ)) : |scaled p t|≤b := by
  rw [scaled,abs_div,abs_of_pos posD]
  exact (div_le_iff₀ posD).mpr ((val_l1 p (interval_arg ht)).trans hp)

theorem point_bounds {c : Curve} (hc : localCheck c) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    0<point c t 0 ∧ point c t 1≤7/100 ∧ dist (point c t) freshPoint≤3/5 := by
  obtain ⟨_,_,_,a,b,j,n⟩ := hc
  have a' : 10*(l1 c.a:ℝ)≤D := by exact_mod_cast a
  have b' : 10000*(l1 c.b:ℝ)≤77*D := by exact_mod_cast b
  have j' : 10*(l1 c.j:ℝ)≤D := by exact_mod_cast j
  have n' : 10*|(c.n:ℝ)|≤D := by exact_mod_cast n
  have av := abs_le.mp (scaled_bound (p:=c.a) (b:=1/10) ht (by linarith only [a']))
  have bv := abs_le.mp (scaled_bound (p:=c.b) (b:=77/10000) ht (by linarith only [b']))
  have jv := abs_le.mp (scaled_bound (p:=c.j) (b:=1/10) ht (by linarith only [j']))
  have nv : |(c.n:ℝ)/D|≤1/10 := by
    rw [abs_div,abs_of_pos posD]; apply (div_le_iff₀ posD).mpr; linarith only [n']
  have nvr := abs_le.mp nv
  refine ⟨?_,?_,?_⟩
  · change 0<1+scaled c.a t; linarith only [av.1]
  · change 623/10000+scaled c.b t≤7/100; linarith only [bv.2]
  · rw [dist_eq_norm]
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤3/5)).mpr
    intro k
    change |(point c t-freshPoint) k|≤_
    fin_cases k <;> simp [point,freshPoint] <;> apply abs_le.mpr <;>
      constructor <;> linarith only [av.1,av.2,bv.1,bv.2,jv.1,jv.2,nvr.1,nvr.2]

private theorem err_bound {p : List ℤ} (h : l1 p*10^46≤denom) {t : ℝ}
    (ht : t∈Icc 0 (1/4)) : |val p (8*t-1)/(denom:ℝ)|≤1/10^46 := by
  have b : (l1 p:ℝ)*10^46≤denom := by exact_mod_cast h
  rw [abs_div,abs_of_pos posDen]
  apply (div_le_iff₀ posDen).mpr
  apply (val_l1 p (interval_arg ht)).trans
  linarith only [b]

private theorem residual_coordinates (c : Curve) (t : ℝ) (v : 0<point c t 0) :
    slope c t-VolumeFlow.coldField (point c t) =
    ![val (errA c) (8*t-1)/(denom:ℝ),val (errB c) (8*t-1)/(denom:ℝ),
      -(val (errJ c) (8*t-1)/(denom:ℝ)),val (errJ c) (8*t-1)/(denom:ℝ)] := by
  rw [VolumeFlow.coldField,profileField_eq_components leftParam v.ne']
  ext k
  fin_cases k <;>
    simp [point,slope,scaled,speed,errA,errB,errJ,val_add,val_mul,val_scale,val,denom,
      gasMomentum,gasEnergy,diffusivity,gammaG,freshEnergy,heat] <;>
    norm_num [D] <;> ring

theorem point_residual {c : Curve} (hc : localCheck c) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    ‖slope c t-VolumeFlow.coldField (point c t)‖≤1/10^46 := by
  rw [residual_coordinates c t (point_bounds hc ht).1]
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤1/10^46)).mpr
  intro k; fin_cases k
  · exact err_bound hc.1 ht
  · exact err_bound hc.2.1 ht
  · change |-(val (errJ c) (8*t-1)/(denom:ℝ))| ≤ _
    rw [abs_neg]; exact err_bound hc.2.2.1 ht
  · exact err_bound hc.2.2.1 ht

#print axioms point_deriv
#print axioms point_endpoint
#print axioms point_bounds
#print axioms point_residual
end HopfSpec.ColdPoly
