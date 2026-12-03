import HopfSpec.SectionTangent

noncomputable section
open Set Metric
open scoped NNReal Interval Topology
namespace HopfSpec

/-- Physical fast amplitude at the end of the fourth unit, at fixed second parameter. -/
def sectionFast (d : FirstJoinData) (z t : ℝ) :=
  fastPhysical d.modes (d.forward 1 (outerNode d ![t,z]))

def fastFiber (i : Fin 2) : Set ℝ := Icc (blockCenter i-blockWidth) (blockCenter i+blockWidth)

private theorem fiber_nonneg : 0 ≤ blockWidth := by norm_num [blockWidth]


theorem fast_fiber_box {t z : ℝ} : (![t,z] : CutoffPoint) ∈ closedBall blockCenter blockWidth ↔
    t ∈ fastFiber 0 ∧ z ∈ fastFiber 1 := by
  rw [mem_closedBall,dist_eq_norm,pi_norm_le_iff_of_nonneg fiber_nonneg]
  have coord (a c : ℝ) : |a-c| ≤ blockWidth ↔ a ∈ Icc (c-blockWidth) (c+blockWidth) := by
    rw [abs_le,mem_Icc]; constructor <;> rintro ⟨l,u⟩ <;> constructor <;> linarith
  constructor
  · intro h
    exact ⟨(coord _ _).mp (h 0),(coord _ _).mp (h 1)⟩
  · rintro ⟨h,k⟩ i
    fin_cases i
    · exact (coord _ _).mpr h
    · exact (coord _ _).mpr k

theorem fast_gain_lower {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    44000 ≤ Real.exp b.gp :=
  (expCheck_sound (I := NonemptyInterval.pure (107/10)) (J := ⟨(44000,45000),by decide⟩)
    (m := 16) (n := 10) (by decide +kernel) (x := (107/10:ℝ)) ⟨by norm_num,by norm_num⟩).1.trans
    (Real.exp_le_exp.mpr (fast_rate_lower hm))

private def fastAxis : CutoffPoint := ![1,0]

private theorem entry_variation (d : FirstJoinData) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    let v := Real.exp (-d.modes.gp) • (fderiv ℝ (d.left 1) p fastAxis)
    ‖tangentWeight v‖ ≤ 51/10 ∧ |fastPhysical d.modes v-1| ≤ 1/50 := by
  let b := d.modes
  let G := Real.exp b.gp
  let h := fderiv ℝ (d.left 1) p fastAxis
  let e := h-G • gasVector b
  have ref : firstBlockReference b 1 fastAxis=G • gasVector b := by
    change b.chart burntScale_pos.ne' (linearTail b (-1) fastAxis)=G • b.chart burntScale_pos.ne' _
    rw [←map_smul]
    congr 1
    funext i
    fin_cases i <;> simp [linearTail,fastAxis,G]
  have normAxis : ‖fastAxis‖ ≤ 1 := by
    apply (pi_norm_le_iff_of_nonneg zero_le_one).mpr; intro i; fin_cases i <;> norm_num [fastAxis,Real.norm_eq_abs]
  have eb : ‖e‖ ≤ 11 := by
    change ‖h-G • gasVector b‖ ≤ _
    rw [←ref]
    exact ((fderiv ℝ (d.left 1) p-firstBlockReference b 1).le_opNorm fastAxis).trans
      ((mul_le_mul (d.endpoint p hp).2.2.1 normAxis (norm_nonneg _) (by norm_num)).trans_eq (mul_one _))
  have inv : Real.exp (-b.gp) ≤ 1/20000 := by
    rw [Real.exp_neg,one_div]
    exact (inv_le_inv₀ (Real.exp_pos _) (by norm_num)).mpr ((show (20000:ℝ) ≤ 44000 by norm_num).trans (fast_gain_lower d.graph.1))
  have decomp : Real.exp (-b.gp) • h = gasVector b + Real.exp (-b.gp) • e := by
    simp only [e,smul_sub,smul_smul,G,Real.exp_neg,inv_mul_cancel₀ (Real.exp_pos _).ne',one_smul]
    abel
  have pg : fastPhysical b (gasVector b)=1 := by simp [gasVector,fast_chart,fastAmplitude]
  change ‖tangentWeight (Real.exp (-b.gp) • h)‖ ≤ _ ∧ |fastPhysical b (Real.exp (-b.gp) • h)-1| ≤ _
  rw [decomp,map_add,map_smul,map_add,map_smul,pg,smul_eq_mul,show 1+Real.exp (-b.gp)*fastPhysical b e-1=Real.exp (-b.gp)*fastPhysical b e by ring]
  constructor
  · refine (norm_add_le _ _).trans ?_
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)]
    have er := (tangent_weight_bounds e).2.trans (mul_le_mul_of_nonneg_left eb (by norm_num))
    exact (add_le_add (weighted_gas_bound d.graph.1) (mul_le_mul inv er (norm_nonneg _) (by norm_num))).trans (by norm_num)
  · rw [abs_mul,abs_of_pos (Real.exp_pos _)]
    have er := (fast_physical_bound d.graph.1 e).trans (mul_le_mul_of_nonneg_left eb (by norm_num))
    exact (mul_le_mul inv er (abs_nonneg _) (by norm_num)).trans (by norm_num)

theorem fast_section_derivative (d : FirstJoinData) (cert : UpstreamControl d)
    {z t : ℝ} (hz : z ∈ fastFiber 1) (ht : t ∈ fastFiber 0) :
    let G := Real.exp d.modes.gp
    DifferentiableAt ℝ (sectionFast d z) t ∧
      G^4/2 ≤ deriv (sectionFast d z) t ∧ deriv (sectionFast d z) t ≤ 3*G^4/2 := by
  let p : CutoffPoint := ![t,z]
  have hp : p ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨ht,hz⟩
  let v := Real.exp (-d.modes.gp) • (fderiv ℝ (d.left 1) p fastAxis)
  let G := Real.exp d.modes.gp
  let P := fastPhysical d.modes
  have ⟨df,err⟩ := section_state_tangent d cert hp fastAxis
  have ent := entry_variation d hp
  change ‖tangentWeight v‖ ≤ 51/10 ∧ |P v-1| ≤ 1/50 at ent
  change |P (fderiv ℝ (sectionState d) p fastAxis)/G^4-P v| ≤ (77/1000)*‖tangentWeight v‖ at err
  have axis : HasDerivAt (fun s : ℝ => (![s,z] : CutoffPoint)) fastAxis t := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · exact hasDerivAt_id t
    · exact hasDerivAt_const t z
  have ds := P.hasFDerivAt.comp_hasDerivAt t (df.hasFDerivAt.comp_hasDerivAt t axis)
  change HasDerivAt (sectionFast d z) (P (fderiv ℝ (sectionState d) p fastAxis)) t at ds
  have pos : 0 < G^4 := by dsimp [G]; positivity
  obtain ⟨el,eu⟩ := abs_le.mp ent.2
  obtain ⟨dl,du⟩ := abs_le.mp err
  refine ⟨ds.differentiableAt,?_,?_⟩ <;> rw [ds.deriv]
  · have b : 1/2 ≤ P (fderiv ℝ (sectionState d) p fastAxis)/G^4 := by linarith only [el,dl,ent.1]
    linarith only [(le_div_iff₀ pos).mp b]
  · have b : P (fderiv ℝ (sectionState d) p fastAxis)/G^4 ≤ 3/2 := by linarith only [eu,du,ent.1]
    linarith only [(div_le_iff₀ pos).mp b]


/-- Two-sided finite-increment estimate, including both faces of the original box. -/
theorem fast_section_chord (d : FirstJoinData) (cert : UpstreamControl d) {z : ℝ} (hz : z ∈ fastFiber 1)
    {x y : ℝ} (hx : x ∈ fastFiber 0) (hy : y ∈ fastFiber 0) (hxy : x ≤ y) :
    let G := Real.exp d.modes.gp
    G^4/2*(y-x) ≤ sectionFast d z y-sectionFast d z x ∧
      sectionFast d z y-sectionFast d z x ≤ (3*G^4/2)*(y-x) := by
  have ds := fun t (ht : t ∈ fastFiber 0) => fast_section_derivative d cert hz ht
  have cont : ContinuousOn (sectionFast d z) (fastFiber 0) := fun t ht => (ds t ht).1.continuousAt.continuousWithinAt
  have diff : DifferentiableOn ℝ (sectionFast d z) (interior (fastFiber 0)) :=
    fun t ht => (ds t (interior_subset ht)).1.differentiableWithinAt
  have cv : Convex ℝ (fastFiber 0) := convex_Icc _ _
  exact ⟨cv.mul_sub_le_image_sub_of_le_deriv cont diff (fun t ht => (ds t (interior_subset ht)).2.1) x hx y hy hxy,
    cv.image_sub_le_mul_sub_of_deriv_le cont diff (fun t ht => (ds t (interior_subset ht)).2.2) x hx y hy hxy⟩

theorem fast_section_range (d : FirstJoinData) (cert : UpstreamControl d) {z : ℝ} (hz : z ∈ fastFiber 1) :
    let F := sectionFast d z
    let c := blockCenter 0
    let w := blockWidth
    let m := (Real.exp d.modes.gp)^4/2
    StrictMonoOn F (fastFiber 0) ∧
    F '' fastFiber 0 = Icc (F (c-w)) (F (c+w)) ∧
    Icc (F c-m*w) (F c+m*w) ⊆ F '' fastFiber 0 ∧
    ∀ a ∈ Icc (F (c-w)) (F (c+w)), ∃! t, t ∈ fastFiber 0 ∧ F t=a := by
  let F := sectionFast d z
  let c := blockCenter 0
  let w := blockWidth
  let m := (Real.exp d.modes.gp)^4/2
  have w0 : 0 ≤ w := fiber_nonneg
  have m0 : 0 < m := by dsimp [m]; positivity
  have le : c-w ≤ c+w := by linarith
  have l : c-w ∈ fastFiber 0 := left_mem_Icc.mpr le
  have r : c+w ∈ fastFiber 0 := right_mem_Icc.mpr le
  have c0 : c ∈ fastFiber 0 := ⟨by linarith,by linarith⟩
  have sm : StrictMonoOn F (fastFiber 0) := by
    intro x hx y hy lt
    have b := (fast_section_chord d cert hz hx hy lt.le).1
    exact sub_pos.mp ((mul_pos m0 (sub_pos.mpr lt)).trans_le b)
  have cont : ContinuousOn F (fastFiber 0) := fun t ht =>
    (fast_section_derivative d cert hz ht).1.continuousAt.continuousWithinAt
  have iv : Icc (F (c-w)) (F (c+w)) ⊆ F '' fastFiber 0 := intermediate_value_Icc le cont
  refine ⟨sm,Subset.antisymm ?_ iv,?_,?_⟩
  · rintro a ⟨t,ht,rfl⟩
    exact ⟨sm.monotoneOn l ht ht.1,sm.monotoneOn ht r ht.2⟩
  · have low := (fast_section_chord d cert hz l c0 c0.1).1
    have high := (fast_section_chord d cert hz c0 r c0.2).1
    change m*(c-(c-w)) ≤ F c-F (c-w) at low
    change m*(c+w-c) ≤ F (c+w)-F c at high
    rw [show c-(c-w)=w by ring] at low
    rw [show c+w-c=w by ring] at high
    intro a ha
    change F c-m*w ≤ a ∧ a ≤ F c+m*w at ha
    exact iv ⟨by linarith only [low,ha.1],by linarith only [high,ha.2]⟩
  · intro a ha
    obtain ⟨t,ht,hit⟩ := iv ha
    exact ⟨t,⟨ht,hit⟩,fun s hs => sm.injOn hs.1 ht (hs.2.trans hit.symm)⟩

theorem fast_section_half_width (d : FirstJoinData) :
    18/10^16 ≤ ((Real.exp d.modes.gp)^4/2)*blockWidth := by
  have h := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 44000) (fast_gain_lower d.graph.1) 4
  unfold blockWidth
  linarith only [h]

/-- A target in the certified numerical interval has a unique entrance parameter. -/
theorem fast_target_preimage (d : FirstJoinData) (cert : UpstreamControl d) {z a : ℝ}
    (hz : z ∈ fastFiber 1) (ha : |a-sectionFast d z (blockCenter 0)| ≤ 18/10^16) :
    ∃! t, t ∈ fastFiber 0 ∧ sectionFast d z t=a := by
  have range := fast_section_range d cert hz
  have center := abs_le.mp (ha.trans (fast_section_half_width d))
  have hit : a ∈ sectionFast d z '' fastFiber 0 :=
    range.2.2.1 ⟨by linarith only [center.1],by linarith only [center.2]⟩
  rw [range.2.1] at hit
  exact range.2.2.2 a hit

/-- Physical meaning of the trace for the very same family on which the bounds hold. -/
theorem base_fast_section_certificate :
    ∃ d : FirstJoinData, UpstreamControl d ∧
      ∀ z ∈ fastFiber 1, ∀ t ∈ fastFiber 0,
        ∃ w, solvesOn (fun _ => profileField leftParam) w 0 4 ∧
          w 0=d.left 0 ![t,z] ∧ fastPhysical d.modes (w 4-burntPoint)=sectionFast d z t := by
  obtain ⟨d,cert⟩ := base_upstream_data
  refine ⟨d,cert,?_⟩
  intro z hz t ht
  obtain ⟨w,ode,a,_,_,b⟩ := upstream_continuation d cert (fast_fiber_box.mpr ⟨ht,hz⟩)
  refine ⟨w,ode,a (show (0:ℝ) ∈ Icc 0 1 from ⟨le_rfl,zero_le_one⟩),?_⟩
  have tail := b (show (4:ℝ) ∈ Icc 3 4 from ⟨by norm_num,le_rfl⟩)
  change w 4=burntPoint+d.forward (4-3) (outerNode d ![t,z]) at tail
  rw [tail,add_sub_cancel_left]
  norm_num [sectionFast]

end HopfSpec
