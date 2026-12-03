import HopfSpec.CenterGrowth
import HopfSpec.CenterInput

noncomputable section
open Set Metric
namespace HopfSpec

private theorem oneU : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩

/-- Compare the actual normalized observable to the signed input over the entire original box. -/
theorem section_fast_input_error (d : FirstJoinData) (cert : UpstreamControl d) {t z : ℝ}
    (ht : t ∈ fastFiber 0) (hz : z ∈ fastFiber 1) :
    |sectionFast d z t/(Real.exp d.modes.gp)^4-(t+fastPlus d.modes*z)| ≤ 11/10^35 := by
  let p : CutoffPoint := ![t,z]
  have hp : p ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨ht,hz⟩
  obtain ⟨w,ode,a,b,c,e⟩ := upstream_continuation d cert hp
  let y s := w s-burntPoint
  have sol : solvesOn (fun _ => baseField) y 0 4 := by
    intro s hs
    simpa only [y,baseField,add_sub_cancel] using (ode s hs).sub_const burntPoint
  have mid := upstream_reentry d cert hp
  have qsmall : ‖firstJoinRoot d p‖ ≤ 1/10^20 := mid.1 1 oneU
  have rsmall : ‖outerNode d p‖ ≤ 2/10^14 := mid.2.1 1 oneU
  have tube s (hs : s ∈ Icc (0:ℝ) 4) : ‖y s‖ ≤ 4/10^8 := by
    change ‖w s-burntPoint‖ ≤ _
    by_cases h1 : s ≤ 1
    · rw [a ⟨hs.1,h1⟩]
      exact ((cert p hp).2 s ⟨hs.1,h1⟩).trans (by norm_num)
    by_cases h2 : s ≤ 2
    · rw [b ⟨(lt_of_not_ge h1).le,h2⟩,add_sub_cancel_left]
      have tm : 2-s ∈ unitSegment := ⟨by linarith only [h2],by linarith only [h1]⟩
      exact (d.retreat.growth _ (qsmall.trans (by norm_num)) _ tm).trans
        ((mul_le_mul_of_nonneg_left qsmall (by norm_num)).trans (by norm_num))
    by_cases h3 : s ≤ 3
    · rw [c ⟨(lt_of_not_ge h2).le,h3⟩,add_sub_cancel_left]
      exact (mid.2.1 _ ⟨by linarith only [h2],by linarith only [h3]⟩).trans (by norm_num)
    · rw [e ⟨(lt_of_not_ge h3).le,hs.2⟩,add_sub_cancel_left]
      have tm : s-3 ∈ unitSegment := ⟨by linarith only [h3],by linarith only [hs.2]⟩
      have fz : d.forward (s-3) 0=0 := by simpa using d.advance.growth 0 (by norm_num) _ tm
      have ub := arc_forward_lip d (rsmall.trans (by norm_num)) (by norm_num : ‖(0:ProfilePoint)‖ ≤ 2/10^13) tm
      rw [fz,sub_zero,sub_zero] at ub
      exact ub.trans ((mul_le_mul_of_nonneg_left rsmall (by norm_num)).trans (by norm_num))
  have y0 : y 0=d.left 0 p-burntPoint := congrArg (·-burntPoint) (a ⟨le_rfl,zero_le_one⟩)
  have y4 : y 4=d.forward 1 (outerNode d p) := by
    change w 4-burntPoint=_
    rw [e (show (4:ℝ) ∈ Icc 3 4 from ⟨by norm_num,le_rfl⟩),add_sub_cancel_left]
    norm_num
  have drift := four_unit_fast_drift d.graph.1 sol tube (y0 ▸ weighted_cutoff_size d cert hp)
  have entry := (actual_fast_nodes d cert hp).1
  rw [y4,y0] at drift
  have factor : Real.exp (-d.modes.gp*4)=((Real.exp d.modes.gp)^4)⁻¹ := by
    rw [show -d.modes.gp*4= -((4:ℕ)*d.modes.gp) by push_cast; ring,Real.exp_neg,Real.exp_nat_mul]
  rw [factor,mul_comm,←div_eq_mul_inv] at drift
  change |sectionFast d z t/(Real.exp d.modes.gp)^4-fastPhysical d.modes (d.left 0 p-burntPoint)| ≤ _ at drift
  change |fastPhysical d.modes (d.left 0 p-burntPoint)-(t+fastPlus d.modes*z)| ≤ _ at entry
  have sum := abs_add_le (sectionFast d z t/(Real.exp d.modes.gp)^4-fastPhysical d.modes (d.left 0 p-burntPoint))
    (fastPhysical d.modes (d.left 0 p-burntPoint)-(t+fastPlus d.modes*z))
  rw [sub_add_sub_cancel] at sum
  linarith only [sum,drift,entry]

private theorem center_mem (i : Fin 2) : blockCenter i ∈ fastFiber i :=
  ⟨sub_le_self _ (by norm_num [blockWidth]),le_add_of_nonneg_right (by norm_num [blockWidth])⟩

private theorem signed_slow_shift (d : FirstJoinData) {z : ℝ} (hz : z ∈ fastFiber 1) :
    -(888/10^36) ≤ fastPlus d.modes*z ∧ fastPlus d.modes*z ≤ 0 := by
  change 734926/10^32-1/10^33 ≤ z ∧ z ≤ 734926/10^32+1/10^33 at hz
  have zp : 0 ≤ z := by linarith only [hz.1]
  have zu : z ≤ 74/10^28 := by linarith only [hz.2]
  have fc := fast_slow_coefficient d.graph.1
  have lo := mul_le_mul_of_nonneg_right fc.1 zp
  exact ⟨by linarith only [lo,zu],mul_nonpos_of_nonpos_of_nonneg fc.2 zp⟩

/-- Absolute position of every fiber center in normalized amplitude units. -/
theorem normalized_section_center (d : FirstJoinData) (cert : UpstreamControl d) {z : ℝ}
    (hz : z ∈ fastFiber 1) :
    sectionFast d z (blockCenter 0)/(Real.exp d.modes.gp)^4 ∈ Icc (-(78/10^35)) (34/10^35) := by
  have err := abs_le.mp (section_fast_input_error d cert (center_mem 0) hz)
  have sh := signed_slow_shift d hz
  have center : blockCenter 0=(225503/10^39:ℝ) := rfl
  constructor <;> linarith only [err.1,err.2,sh.1,sh.2,center]

theorem section_center_enclosure (d : FirstJoinData) (cert : UpstreamControl d) {z : ℝ}
    (hz : z ∈ fastFiber 1) :
    sectionFast d z (blockCenter 0) ∈ Icc (-(25/10^15)) (11/10^15) := by
  have h := normalized_section_center d cert hz
  have pos : 0 < (Real.exp d.modes.gp)^4 := by positivity
  have gain := pow_le_pow_left₀ (Real.exp_pos d.modes.gp).le (base_fast_gain d.graph.1) 4
  exact ⟨by linarith only [(le_div_iff₀ pos).mp h.1,gain],by linarith only [(div_le_iff₀ pos).mp h.2,gain]⟩

theorem normalized_center_oscillation (d : FirstJoinData) (cert : UpstreamControl d) {z z' : ℝ}
    (hz : z ∈ fastFiber 1) (hz' : z' ∈ fastFiber 1) :
    |sectionFast d z (blockCenter 0)/(Real.exp d.modes.gp)^4-
      sectionFast d z' (blockCenter 0)/(Real.exp d.modes.gp)^4| ≤ 221/10^36 := by
  have a := abs_le.mp (section_fast_input_error d cert (center_mem 0) hz)
  have b := abs_le.mp (section_fast_input_error d cert (center_mem 0) hz')
  have gap : |z-z'| ≤ 2*blockWidth := abs_le.mpr (by constructor <;> linarith only [hz.1,hz.2,hz'.1,hz'.2])
  have cf := fast_slow_coefficient d.graph.1
  have bound : |fastPlus d.modes| ≤ 12/10^8 := abs_le.mpr ⟨cf.1,by linarith only [cf.2]⟩
  have prod := mul_le_mul bound gap (abs_nonneg _) (by norm_num)
  rw [←abs_mul,mul_sub] at prod
  unfold blockWidth at prod
  exact abs_le.mpr (by constructor <;> linarith only [a.1,a.2,b.1,b.2,(abs_le.mp prod).1,(abs_le.mp prod).2])

/-- One fixed interval in physical fast-amplitude units is covered by every slow fiber. -/
theorem common_fast_targets (d : FirstJoinData) (cert : UpstreamControl d) {z a : ℝ}
    (hz : z ∈ fastFiber 1) (ha : |a| ≤ 8/10^16) :
    ∃! t, t ∈ fastFiber 0 ∧ sectionFast d z t=a := by
  let l := blockCenter 0-blockWidth
  let r := blockCenter 0+blockWidth
  let G := Real.exp d.modes.gp
  have lr : l ≤ r := by dsimp [l,r]; linarith only [show 0 ≤ blockWidth by norm_num [blockWidth]]
  have el := (abs_le.mp (section_fast_input_error d cert (left_mem_Icc.mpr lr) hz)).2
  have er := (abs_le.mp (section_fast_input_error d cert (right_mem_Icc.mpr lr) hz)).1
  have sh := signed_slow_shift d hz
  have hl : l=(225503/10^39:ℝ)-1/10^33 := rfl
  have hr : r=(225503/10^39:ℝ)+1/10^33 := rfl
  have fl : sectionFast d z l/G^4 ≤ -(66/10^35) := by
    change sectionFast d z l/G^4-(l+fastPlus d.modes*z) ≤ _ at el
    linarith only [el,hl,sh.2]
  have fr : 22/10^35 ≤ sectionFast d z r/G^4 := by
    change _ ≤ sectionFast d z r/G^4-(r+fastPlus d.modes*z) at er
    linarith only [er,hr,sh.1]
  have gain : (44000:ℝ)^4 ≤ G^4 := pow_le_pow_left₀ (by norm_num) (fast_gain_lower d.graph.1) 4
  have pos : 0 < G^4 := by dsimp [G]; positivity
  have left := (div_le_iff₀ pos).mp fl
  have right := (le_div_iff₀ pos).mp fr
  apply (fast_section_range d cert hz).2.2.2 a
  exact ⟨by linarith only [left,gain,(abs_le.mp ha).1],by linarith only [right,gain,(abs_le.mp ha).2]⟩

end HopfSpec
