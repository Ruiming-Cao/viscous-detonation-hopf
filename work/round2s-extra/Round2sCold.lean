import Round2qFlowLast
import HopfSpec.BenchmarkBounds

noncomputable section
open Set Metric Filter
open scoped Topology
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes
open private spec in face_control
open private field_lip solved decode_encode in last_four_valid

def arc (i : Fin 2) : Fin 4 := ⟨2+i.val,by omega⟩
def lo : ProfilePoint := ![99/100,3/50,9999/10000,-1/1000]
def hi : ProfilePoint := ![101/100,13/200,10001/10000,1/1000]
def box := Icc lo hi

private theorem subset : box ⊆ window := by
  have l : lower≤lo := by intro i; fin_cases i <;> norm_num [lower,lo]
  have r : hi≤upper := by intro i; fin_cases i <;> norm_num [upper,hi]
  exact Icc_subset_Icc l r

set_option maxRecDepth 30000 in
set_option maxHeartbeats 20000000 in
private theorem codes (i : Fin 2) : let n:=tailNode (arc i)
    (739/1000:ℚ)≤raw n 0-radius n ∧ raw n 0+radius n≤747/1000 ∧
    (-907/1000:ℚ)≤raw n 1-radius n ∧ raw n 1+radius n≤ -904/1000 ∧
    (9999/10000:ℚ)≤raw n 2+raw n 3-2*radius n ∧ raw n 2+raw n 3+2*radius n≤10001/10000 ∧
    (-1/1000:ℚ)≤raw n 3-radius n ∧ raw n 3+radius n≤1/1000 := by
  revert i; decide +kernel

private theorem entrance (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ)) : encode x∈box := by
  let n:=tailNode (arc i)
  have d (k : Fin 4) : |x k-(raw n k:ℝ)| ≤ (radius n:ℝ) := (norm_le_pi_norm (x-center n) k).trans hx
  obtain ⟨a,b,c,e,f,g,h,j⟩ := codes i
  have conv {u v : ℚ} (hh : u≤v) : (u:ℝ)≤v := Rat.cast_le.mpr hh
  replace a := conv a; replace b := conv b; replace c := conv c; replace e := conv e
  replace f := conv f; replace g := conv g; replace h := conv h; replace j := conv j
  push_cast at a b c e f g h j
  have d0 := abs_le.mp (d 0); have d1 := abs_le.mp (d 1)
  have d2 := abs_le.mp (d 2); have d3 := abs_le.mp (d 3)
  dsimp only [n] at d0 d1 d2 d3
  constructor <;> intro k <;> fin_cases k <;> simp [encode,burntPoint,lo,hi] <;>
    linarith only [a,b,c,e,f,g,h,j,d0.1,d0.2,d1.1,d1.2,d2.1,d2.2,d3.1,d3.2,
      burntVolume_certified.1,burntVolume_certified.2,burntTemperature_certified.1,burntTemperature_certified.2]

private theorem form {y : ProfilePoint} (hy : y∈box) : field y =
    ![20*gasMomentum (y 0) (y 1),20*y 0*gasEnergy (y 0) (y 1) (y 2-y 3) (y 3),0,-20*(y 0)^2*y 3] := by
  have e : y 1≤13/200 := hy.2 1
  have h : ¬ignitionTemp<y 1 := not_lt.mpr (e.trans (by norm_num [ignitionTemp]))
  rw [spec (subset hy)]
  simp [ignition,if_neg h]

private theorem faces (i : Fin 4) : (∀ y∈box, y i=lo i → 0≤field y i) ∧
    (∀ y∈box, y i=hi i → field y i≤0) := by
  fin_cases i
  · constructor <;> intro y hy h
    · change y 0=99/100 at h
      have e : y 1≤13/200 := hy.2 1
      rw [form hy]; change 0≤20*gasMomentum _ _
      unfold gasMomentum gammaG freshEnergy; rw [h]; linarith
    · change y 0=101/100 at h
      have e : 3/50≤y 1 := hy.1 1
      rw [form hy]; change 20*gasMomentum _ _≤0
      unfold gasMomentum gammaG freshEnergy; rw [h]; linarith
  · constructor <;> intro y hy h
    · change y 1=3/50 at h
      have v : 99/100≤y 0 := hy.1 0
      have w : y 0≤101/100 := hy.2 0
      have n : y 2≤10001/10000 := hy.2 2
      rw [form hy]; change 0≤20*y 0*gasEnergy _ _ _ _
      apply mul_nonneg (by linarith)
      unfold gasEnergy gammaG freshEnergy heat; rw [h]
      nlinarith only [sq_nonneg (y 0-1),w,n]
    · change y 1=13/200 at h
      have v : 99/100≤y 0 := hy.1 0
      have w : y 0≤101/100 := hy.2 0
      have n : 9999/10000≤y 2 := hy.1 2
      rw [form hy]; change 20*y 0*gasEnergy _ _ _ _≤0
      apply mul_nonpos_of_nonneg_of_nonpos (by linarith)
      unfold gasEnergy gammaG freshEnergy heat; rw [h]
      nlinarith only [mul_nonneg (sub_nonneg.mpr v) (sub_nonneg.mpr w),v,n,w]
  · constructor <;> intro y hy _ <;> rw [form hy] <;> simp
  · constructor <;> intro y hy h
    · change y 3= -1/1000 at h
      rw [form hy]; change 0≤ -20*(y 0)^2*y 3; rw [h]; nlinarith [sq_nonneg (y 0)]
    · change y 3=1/1000 at h
      rw [form hy]; change -20*(y 0)^2*y 3≤0; rw [h]; nlinarith [sq_nonneg (y 0)]

/-- Every initial point in either of the last two frozen boxes remains in the cold rectangle. -/
theorem last_two_window (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t∈Icc 0 (1/4)) : encode (trajectory t x)∈box := by
  obtain ⟨L,lip⟩ := field_lip
  obtain ⟨u,ini,du,reg⟩ := invariant_box (H:=1/4) (by norm_num) (entrance i hx)
    (lip.mono subset) (fun j => Or.inl (faces j))
  have val : Valid x (fun s => decode (u s)) := by
    refine ⟨?_,fun s hs => solved (du s hs),?_⟩
    · change decode (u 0)=x; rw [ini,decode_encode]
    · intro s hs
      have v : 99/100≤u s 0 := (reg s hs).1 0
      change 0<zndVolume 0+(u s 0-zndVolume 0); linarith
  rw [trajectory_of_solution val ht]
  have inv (y : ProfilePoint) : encode (decode y)=y := by
    ext k; fin_cases k <;> simp [encode,decode,gas,burntPoint]
  simpa only [inv] using reg t ht

theorem last_two_cold (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    (burntPoint+trajectory t x) 1≤ ignitionTemp-7/5000 ∧
      ignition leftParam ((burntPoint+trajectory t x) 1)=0 := by
  have e : (burntPoint+trajectory t x) 1≤13/200 := (last_two_window i hx ht).2 1
  refine ⟨e.trans (by norm_num [ignitionTemp]),?_⟩
  exact if_neg (not_lt.mpr (e.trans (by norm_num [ignitionTemp])))

/-- The cold vector field in burnt-relative coordinates, including general data with z+j ≠ 1. -/
def polynomial (x : ProfilePoint) : ProfilePoint :=
  let w:=burntPoint+x
  ![gasMomentum (w 0) (w 1)/diffusivity,w 0*gasEnergy (w 0) (w 1) (w 2) (w 3)/diffusivity,
    (w 0)^2*w 3/diffusivity,-((w 0)^2*w 3/diffusivity)]

theorem locally_polynomial (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t∈Icc 0 (1/4)) : baseField =ᶠ[𝓝 (trajectory t x)] polynomial := by
  have v : 99/100≤(burntPoint+trajectory t x) 0 := (last_two_window i hx ht).1 0
  have e := (last_two_cold i hx ht).1
  have cont (k : Fin 4) : Continuous (fun z : ProfilePoint => (burntPoint+z) k) :=
    (continuous_const.add (continuous_apply k))
  have hv := (cont 0).continuousAt (Ioi_mem_nhds (show 0<(burntPoint+trajectory t x) 0 by linarith only [v]))
  have he := (cont 1).continuousAt (Iio_mem_nhds (show (burntPoint+trajectory t x) 1< ignitionTemp by linarith only [e]))
  filter_upwards [hv,he] with z vz ez
  change 0<(burntPoint+z) 0 at vz
  change (burntPoint+z) 1< ignitionTemp at ez
  rw [baseField,profileField_eq_components leftParam vz.ne']
  have ig : ignition leftParam ((burntPoint+z) 1)=0 := if_neg (not_lt.mpr ez.le)
  rw [ig]
  simp only [polynomial,mul_zero,zero_mul,zero_sub]

theorem sum_conserved (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖≤(radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t∈Icc 0 (1/4)) : trajectory t x 2+trajectory t x 3=x 2+x 3 := by
  let u s:=trajectory s x
  let g s:=u s 2+u s 3
  have val := last_four_valid (arc i) hx
  have d s (hs : s∈Icc 0 (1/4)) : HasDerivWithinAt g 0 (Icc 0 (1/4)) s := by
    have ds := hasDerivWithinAt_pi.mp (val.2.1 s hs)
    have eqn := (locally_polynomial i hx hs).eq_of_nhds
    have zero : baseField (trajectory s x) 2 + baseField (trajectory s x) 3=0 := by
      rw [eqn]; simp [polynomial]
    have der := (ds 2).add (ds 3)
    change HasDerivWithinAt g (baseField (trajectory s x) 2+baseField (trajectory s x) 3) (Icc 0 (1/4)) s at der
    rwa [zero] at der
  have bound := (convex_Icc (0:ℝ) (1/4)).norm_image_sub_le_of_norm_hasDerivWithin_le d
    (C:=0) (fun _ _ => by simp) (left_mem_Icc.mpr (by norm_num)) ht
  have zero : g t-g 0=0 := norm_le_zero_iff.mp (by simpa using bound)
  simpa only [g,u,val.1] using sub_eq_zero.mp zero

#print axioms last_two_cold
#print axioms locally_polynomial
#print axioms sum_conserved
end HopfSpec.VolumeFlow.Cold
