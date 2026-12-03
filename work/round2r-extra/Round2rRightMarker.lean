import Round2qPhysical
import HopfSpec.PhaseSection

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes
open private input_region field_lip solved decode_encode in last_four_valid
open private barrier in invariant_box

theorem last_four_window (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    encode (trajectory t x)∈window := by
  obtain ⟨xm,nm⟩ := input_region i hx
  obtain ⟨L,lip⟩ := field_lip
  obtain ⟨u,ini,du,reg⟩ := invariant_box (by norm_num) xm lip (face_control nm)
  have val : Valid x (fun s => decode (u s)) := by
    refine ⟨?_,fun s hs => solved (du s hs),?_⟩
    · change decode (u 0)=x; rw [ini,decode_encode]
    · intro s hs
      have v : 11/20≤u s 0 := (reg s hs).1 0
      change 0<zndVolume 0+(u s 0-zndVolume 0); linarith
  rw [trajectory_of_solution val ht]
  have eqn (y : ProfilePoint) : encode (decode y)=y := by
    ext k; fin_cases k <;> simp [encode,decode,gas,burntPoint]
  simpa only [eqn] using reg t ht

private theorem momentum_bound {v e : ℝ} (hv : 11/20≤v) (hv' : v≤7/10) (he : e≤8/25) :
    2≤gasMomentum v e/diffusivity := by
  have h := mul_le_mul hv (sub_le_sub_left hv' 1) (by linarith) (by linarith)
  unfold gasMomentum diffusivity gammaG freshEnergy
  nlinarith only [h,he,hv]

theorem momentum_at_marker {e : ℝ} (he : e≤8/25) : 2≤gasMomentum marker e/diffusivity :=
  momentum_bound (by linarith only [marker_bounds.1]) (by linarith only [marker_bounds.2]) he

private abbrev vol (x : ProfilePoint) := zndVolume 0 + x 0

theorem quarter_marker (i : Fin 4) {x : ProfilePoint} (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    (start : marker≤vol x) {t : ℝ} (ht : t∈Icc 0 (1/4)) :
    marker+t/100≤vol (trajectory t x) := by
  let u s := trajectory s x
  let f s := marker+s/100-vol (u s)
  have val := last_four_valid i hx
  have d (s : ℝ) (hs : s∈Icc 0 (1/4)) :
      HasDerivWithinAt f (1/100-baseField (u s) 0) (Icc 0 (1/4)) s := by
    have d0 := (hasDerivWithinAt_pi.mp (val.2.1 s hs)) 0
    simpa only [f,vol,id_eq,one_div] using
      ((((hasDerivAt_id s).div_const 100).const_add marker).hasDerivWithinAt.sub (d0.const_add (zndVolume 0)))
  have init : f 0≤0 := by simpa [f,u,val.1] using sub_nonpos.mpr start
  have sign (s : ℝ) (hs : s∈Ioo 0 (1/4)) (h : 0<f s) : 1/100-baseField (u s) 0≤0 := by
    have win := last_four_window i hx (Ioo_subset_Icc_self hs)
    have v : 11/20≤vol (u s) := win.1 0
    have e : (burntPoint+u s) 1≤8/25 := win.2 1
    have w : vol (u s)≤7/10 := by dsimp only [f] at h; linarith only [h,hs.2,marker_bounds.2]
    have m := momentum_bound v w e
    have pos : (burntPoint+u s) 0≠0 := by exact ((by norm_num : (0:ℝ)<11/20).trans_le v).ne'
    rw [baseField,profileField_eq_components leftParam pos]
    change 1/100-gasMomentum (vol (u s)) _/diffusivity≤0
    linarith only [m]
  exact sub_nonpos.mp (barrier (by norm_num) d init sign t ht)

/-- An arbitrary solution from a frozen entrance agrees even when positivity
has not been given for that competing solution. -/
theorem quarter_agrees (i : Fin 4) {x : ProfilePoint} (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ))
    {u : ℝ→ProfilePoint} (ini : u 0=x) (du : solvesOn (fun _=>baseField) u 0 (1/4)) :
    EqOn u (fun t => trajectory t x) (Icc 0 (1/4)) := by
  classical
  let v s := vol (u s)
  have val := last_four_valid i hx
  have v0 : 11/20≤v 0 := by
    have h := (last_four_window i hx (t:=0) (by norm_num)).1 0
    change 11/20≤vol (trajectory 0 x) at h
    simpa only [v,ini,val.1] using h
  have cv : ContinuousOn v (Icc 0 (1/4)) := fun s hs =>
    (((hasDerivWithinAt_pi.mp (du s hs)) 0).const_add (zndVolume 0)).continuousWithinAt
  have pos : ∀ s∈Icc 0 (1/4),positive (u s) := by
    intro t ht
    by_contra! bad
    change ¬ 0<v t at bad
    let K := {s∈Icc 0 t | v s=1/4}
    have sub : Icc 0 t⊆Icc 0 (1/4) := Icc_subset_Icc_right ht.2
    have hit {s : ℝ} (hs : s∈Icc 0 t) (hlo : v s≤0) :
        ∃ a∈Icc 0 s, v a=1/4 :=
      intermediate_value_Icc' hs.1 (cv.mono (Icc_subset_Icc_right (hs.2.trans ht.2)))
        (show 1/4∈Icc (v s) (v 0) from ⟨hlo.trans (by norm_num),(by norm_num : (1/4:ℝ)≤11/20).trans v0⟩)
    have closed : IsClosed K := isClosed_Icc.isClosed_eq (cv.mono sub) continuousOn_const
    have compact : IsCompact K := isCompact_Icc.of_isClosed_subset closed (fun _ ha => ha.1)
    obtain ⟨b,hb,vb⟩ := hit (right_mem_Icc.mpr ht.1) (le_of_not_gt bad)
    obtain ⟨a,ha,minimal⟩ := compact.exists_isMinOn ⟨b,hb,vb⟩ continuousOn_id
    have p s (hs : s∈Icc 0 a) : positive (u s) := by
      change 0<v s
      by_contra! hn
      obtain ⟨c,hc,vc⟩ := hit ⟨hs.1,hs.2.trans ha.1.2⟩ hn
      have cmp : a≤c := minimal (show c∈K from ⟨⟨hc.1,hc.2.trans (hs.2.trans ha.1.2)⟩,vc⟩)
      have eqn : s=a := le_antisymm hs.2 (cmp.trans hc.2)
      rw [eqn,ha.2] at hn; norm_num at hn
    have inc : Icc 0 a⊆Icc 0 (1/4) := Icc_subset_Icc_right (ha.1.2.trans ht.2)
    have eqn := physical_unique ha.1.1 (fun s hs => (du s (inc hs)).mono inc)
      (fun s hs => (val.2.1 s (inc hs)).mono inc) p (fun s hs => val.2.2 s (inc hs))
      (ini.trans val.1.symm) (right_mem_Icc.mpr ha.1.1)
    have win := (last_four_window i hx (t:=a) (inc (right_mem_Icc.mpr ha.1.1))).1 0
    change 11/20≤vol (trajectory a x) at win
    have atHit : vol (u a)=1/4 := ha.2
    rw [eqn] at atHit
    linarith only [atHit,win]
  exact physical_unique (by norm_num) du val.2.1 pos val.2.2 (ini.trans val.1.symm)

#print axioms quarter_marker
#print axioms quarter_agrees
end HopfSpec.VolumeFlow
