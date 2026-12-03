import Round2qFlowBox
import Round2qFlowFaces
import TransitionNodeTemperature

noncomputable section
open Set Metric
open scoped Topology NNReal ContDiff
namespace HopfSpec.VolumeFlow
open TransitionNodes

def tailNode (i : Fin 4) : Fin 325 := ⟨320+i.val,by omega⟩

set_option maxRecDepth 30000 in
set_option maxHeartbeats 20000000 in
private theorem input_table (i : Fin 4) : let n:=tailNode i
    (37/100:ℚ)≤raw n 0-radius n ∧ raw n 0+radius n≤3/4 ∧
    (-91/100:ℚ)≤raw n 1-radius n ∧ raw n 1+radius n≤ -67/100 ∧
    (999/1000:ℚ)≤raw n 2+raw n 3-2*radius n ∧ raw n 2+raw n 3+2*radius n≤1001/1000 ∧
    (-1/100:ℚ)≤raw n 3-radius n ∧ raw n 3+radius n≤3/20 := by
  revert i; decide +kernel

private theorem input_region (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) :
    encode x∈window ∧ (999/1000≤encode x 2 ∧ encode x 2≤1001/1000) := by
  let n:=tailNode i
  have d (k : Fin 4) : |x k-(raw n k:ℝ)| ≤ (radius n:ℝ) :=
    (norm_le_pi_norm (x-center n) k).trans hx
  obtain ⟨a,b,c,e,f,g,h,j⟩ := input_table i
  have conv {u v : ℚ} (hh : u≤v) : (u:ℝ)≤v := Rat.cast_le.mpr hh
  replace a := conv a; replace b := conv b; replace c := conv c; replace e := conv e
  replace f := conv f; replace g := conv g; replace h := conv h; replace j := conv j
  push_cast at a b c e f g h j
  have v1 := (conv (by decide +kernel : (1/4:ℚ)≤BurntTightInputs.vol.fst)).trans BurntTightInputs.volume_ok.1
  have v2 := BurntTightInputs.volume_ok.2.trans (conv (by decide +kernel : BurntTightInputs.vol.snd≤(26/100:ℚ)))
  have t1 := (conv (by decide +kernel : (96/100:ℚ)≤BurntTightInputs.temp.fst)).trans BurntTightInputs.temperature_ok.1
  have t2 := BurntTightInputs.temperature_ok.2.trans (conv (by decide +kernel : BurntTightInputs.temp.snd≤(97/100:ℚ)))
  push_cast at v1 v2 t1 t2
  have d0 := abs_le.mp (d 0); have d1 := abs_le.mp (d 1)
  have d2 := abs_le.mp (d 2); have d3 := abs_le.mp (d 3)
  dsimp only [n] at d0 d1 d2 d3
  have hn : 999/1000≤x 2+x 3 ∧ x 2+x 3≤1001/1000 := by
    constructor <;> linarith only [d2.1,d2.2,d3.1,d3.2,f,g]
  refine ⟨⟨?_,?_⟩,hn⟩ <;> intro k <;> fin_cases k <;>
    simp [encode,burntPoint,lower,upper] <;>
    linarith only [a,b,c,e,h,j,d0.1,d0.2,d1.1,d1.2,d3.1,d3.2,v1,v2,t1,t2,hn.1,hn.2]

private theorem field_lip : ∃ L : ℝ≥0, LipschitzOnWith L field window := by
  have gasS : ContDiff ℝ ∞ gas := by
    have ev := contDiff_pi.mp (show ContDiff ℝ ∞ (id : ProfilePoint→ProfilePoint) from contDiff_id)
    apply contDiff_pi.mpr; intro i; fin_cases i
    · exact ev 0
    · exact ev 1
    · exact (ev 2).sub (ev 3)
    · exact ev 3
  have sm (y : ProfilePoint) (yw : y∈window) : ContDiffAt ℝ ∞ field y := by
    have hv : 11/20≤y 0 := yw.1 0
    have h := (ig_profile_smooth (a:=leftParam) (by norm_num [leftParam])
      (show 0<gas y 0 by change 0<y 0; linarith)).comp y gasS.contDiffAt
    have sc (k : Fin 4) := (contDiffAt_pi.mp h) k
    apply contDiffAt_pi.mpr; intro i
    fin_cases i
    · exact sc 0
    · exact sc 1
    · exact (sc 2).add (sc 3)
    · exact sc 3
  have cd : ContinuousOn (fderiv ℝ field) window := fun y hy =>
    ((sm y hy).fderiv_right (m:=1) (WithTop.coe_le_coe.mpr le_top)).continuousAt.continuousWithinAt
  obtain ⟨K,hK⟩ := isCompact_Icc.exists_bound_of_continuousOn cd
  exact ⟨K.toNNReal, (convex_Icc _ _).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun y hy => ((sm y hy).differentiableAt (by simp)).hasFDerivAt.hasFDerivWithinAt)
    (fun y hy => NNReal.coe_le_coe.mp ((hK y hy).trans (Real.le_coe_toNNReal _)))⟩

private theorem decode_encode (x : ProfilePoint) : decode (encode x)=x := by
  funext i; fin_cases i <;> simp [decode,encode,gas,burntPoint]

private theorem solved {u : ℝ→ProfilePoint} {t H : ℝ}
    (du : HasDerivWithinAt u (field (u t)) (Icc 0 H) t) :
    HasDerivWithinAt (fun s => decode (u s)) (baseField (decode (u t))) (Icc 0 H) t := by
  have d := hasDerivWithinAt_pi.mp du
  have g : HasDerivWithinAt (fun s => gas (u s)) (profileField leftParam (gas (u t))) (Icc 0 H) t := by
    apply hasDerivWithinAt_pi.mpr; intro k
    fin_cases k
    · exact d 0
    · exact d 1
    · simpa [gas,field] using (d 2).sub (d 3)
    · exact d 3
  convert g.sub_const burntPoint using 1
  simp [baseField,decode]

/-- All four last frozen entrance boxes admit the actual full-temperature quarter trajectory. -/
theorem last_four_valid (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) :
    Valid x (fun t => trajectory t x) := by
  obtain ⟨xm,nm⟩ := input_region i hx
  obtain ⟨L,lip⟩ := field_lip
  obtain ⟨u,ini,du,reg⟩ := invariant_box (by norm_num) xm lip (face_control nm)
  apply trajectory_valid
  refine ⟨fun t => decode (u t),?_,fun t ht => solved (du t ht),?_⟩
  · change decode (u 0)=x
    rw [ini,decode_encode]
  · intro t ht
    have h : 11/20≤u t 0 := (reg t ht).1 0
    change 0<zndVolume 0+(u t 0-zndVolume 0)
    linarith

theorem last_four_regular (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) :
    (∀ᶠ y in 𝓝 x, Valid y (fun t => trajectory t y)) ∧
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t∈Icc 0 (1/4), HasFDerivAt (trajectory t) (V t) x) ∧
      ∀ h, solvesOn (fun t v => fderiv ℝ baseField (trajectory t x) v) (fun t => V t h) 0 (1/4) :=
  open_derivative ⟨_,last_four_valid i hx⟩

#print axioms last_four_valid
#print axioms last_four_regular
end HopfSpec.VolumeFlow
