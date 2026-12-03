import HopfSpec.DownstreamShooting

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec

/-- The downstream projection fixes the target of the upstream fast coordinate. -/
def matchInputs (d : FirstJoinData) (z : fastFiber 1) (q : ProfilePoint)
    (range : |fastPhysical d.modes q| ≤ 8/10^16) : SectionParameters :=
  (z,⟨fastPhysical d.modes q,range⟩)

def downstreamResidual (d : FirstJoinData) (cert : UpstreamControl d) (z : fastFiber 1)
    (q : ProfilePoint) (range : |fastPhysical d.modes q| ≤ 8/10^16) : Fin 3 → ℝ :=
  otherModes d.modes (selectedState d cert (matchInputs d z q range))-otherModes d.modes q

theorem downstream_residual_zero_iff (d : FirstJoinData) (cert : UpstreamControl d)
    (z : fastFiber 1) (q : ProfilePoint) (range : |fastPhysical d.modes q| ≤ 8/10^16) :
    downstreamResidual d cert z q range=0 ↔
      ∃! t : ℝ, t ∈ fastFiber 0 ∧ sectionState d ![t,(z:ℝ)]=q := by
  exact sub_eq_zero.trans (reduced_section_match_iff d cert (matchInputs d z q range) rfl).symm

/-- A whole-line connection on the specified upstream slow fiber and downstream arc. -/
def JoinedProfile (d : FirstJoinData) (z : fastFiber 1) (v : ℝ → ProfilePoint) : Prop :=
  ∃ (w : ℝ → ProfilePoint) (t : ℝ), t ∈ fastFiber 0 ∧
    w 0=d.left 0 ![t,(z:ℝ)] ∧ w 4-burntPoint=sectionState d ![t,(z:ℝ)] ∧
    EqOn w v (Icc 4 185) ∧ (∀ s, HasDerivAt w (profileField leftParam (w s)) s) ∧
    Tendsto w atBot (𝓝 burntPoint) ∧ Tendsto w atTop (𝓝 freshPoint) ∧
    w 184 0=marker ∧ ∀ s ≥ 185, w s 1 ≤ ignitionTemp

/-- Fixed-clock version. It also covers zero or negative cold flux. -/
theorem fixed_clock_matching_iff (d : FirstJoinData) (cert : UpstreamControl d)
    (z : fastFiber 1) {v : ℝ → ProfilePoint}
    (sol : solvesOn (fun _ => profileField leftParam) v 4 185)
    (plane : v 185 2+v 185 3=1) (small : tailEnergy (freshCoordinates (v 185)) ≤ (1/2000:ℝ)^2)
    (range : |fastPhysical d.modes (v 4-burntPoint)| ≤ 8/10^16) :
    (v 184 0=marker ∧ downstreamResidual d cert z (v 4-burntPoint) range=0) ↔
      JoinedProfile d z v := by
  let q := v 4-burntPoint
  let u := matchInputs d z q range
  have h4 : (4:ℝ) ∈ Icc 4 185 := by constructor <;> norm_num
  have h184 : (184:ℝ) ∈ Icc 4 185 := by constructor <;> norm_num
  have h185 : (185:ℝ) ∈ Icc 4 185 := by constructor <;> norm_num
  constructor
  · rintro ⟨mark,hres⟩
    have eqn : selectedState d cert u=q := (section_coordinates_eq_iff d.modes _ _).2
      ⟨(selected_fast_spec d cert u).2,sub_eq_zero.mp hres⟩
    obtain ⟨l,ode,hstart,hend,_⟩ := selected_state_realization d cert u
    have join : v 4=l 4 := sub_left_inj.mp (eqn.symm.trans hend.symm)
    obtain ⟨p,ode',pl,pv⟩ := joinExactSegments (by norm_num : (0:ℝ) ≤ 4) (by norm_num) ode sol join
    have h₀ : (0:ℝ) ∈ Icc 0 4 := ⟨le_rfl,by norm_num⟩
    have hp := fast_fiber_box.mpr (And.intro (selected_fast_spec d cert u).1 z.property)
    have start := ((pl h₀).trans hstart).trans (d.start _ hp)
    have p185 := pv h185
    have p184 := pv h184
    have ends := (block_matching_iff d.graph hp ode' start (p185 ▸ small)).mp
      ((phaseResidual_zero_iff ..).2 ⟨p184 ▸ mark,p185 ▸ plane⟩)
    obtain ⟨w,wp,dw,minus,plus,hit,tail⟩ := ends
    have restrict : EqOn w v (Icc 4 185) := fun s hs =>
      (wp (show s ∈ Icc 0 185 from ⟨(by norm_num : (0:ℝ) ≤ 4).trans hs.1,hs.2⟩)).trans (pv hs)
    refine ⟨w,selectedFast d cert u,(selected_fast_spec d cert u).1,?_,?_,restrict,dw,minus,plus,hit,tail⟩
    · exact ((wp (show (0:ℝ) ∈ Icc 0 185 from ⟨le_rfl,by norm_num⟩)).trans (pl h₀)).trans hstart
    · rw [restrict h4]
      exact eqn.symm
  · rintro ⟨w,t,ht,_,endpt,agree,_,_,_,hm,_⟩
    refine ⟨agree h184 ▸ hm,?_⟩
    apply sub_eq_zero.mpr
    exact (full_section_match_exists_iff d cert u rfl).1
      ⟨t,ht,endpt.symm.trans (congrArg (fun x => x-burntPoint) (agree h4))⟩

/-- The sampled state is centered at the upstream equilibrium, 180 units before the marker. -/
def downstreamTrace {σ c} (A : ColdPhaseArc σ c) : ProfilePoint :=
  phaseOrbit A 4-burntPoint

theorem downstream_trace_time {σ c} (A : ColdPhaseArc σ c) :
    downstreamTrace A=A.orbit (downstreamPhase A-180)-burntPoint :=
  congrArg (fun x => x-burntPoint) (phase_orbit_solves A).2.2.1

/-- A family of backward arcs gives a square residual on one upstream and two downstream coordinates. -/
def familyResidual {σ : ℝ} {U : Set CutoffPoint} (d : FirstJoinData) (cert : UpstreamControl d)
    (F : (c : U) → ColdPhaseArc σ c.val)
    (range : ∀ c, |fastPhysical d.modes (downstreamTrace (F c))| ≤ 8/10^16)
    (z : fastFiber 1) (c : U) : Fin 3 → ℝ :=
  downstreamResidual d cert z (downstreamTrace (F c)) (range c)

theorem downstream_family_zero_iff {σ : ℝ} {U : Set CutoffPoint} (d : FirstJoinData)
    (cert : UpstreamControl d) (F : (c : U) → ColdPhaseArc σ c.val)
    (range : ∀ c, |fastPhysical d.modes (downstreamTrace (F c))| ≤ 8/10^16)
    (z : fastFiber 1) (c : U)
    (cold : ∀ t ∈ Icc (downstreamPhase (F c)+1) 0, (F c).orbit t 1 ≤ ignitionTemp)
    (small : tailEnergy (freshCoordinates (phaseOrbit (F c) 185)) ≤ (1/2000:ℝ)^2) :
    familyResidual d cert F range z c=0 ↔ JoinedProfile d z (phaseOrbit (F c)) := by
  have h := fixed_clock_matching_iff d cert z (phase_orbit_solves (F c)).1
    (phase_orbit_cold_plane (F c) cold) small (range c)
  exact ⟨fun eqn => h.1 ⟨(phase_orbit_solves (F c)).2.1,eqn⟩,fun w => (h.2 w).2⟩

/-- Continuity of the computed downstream trace suffices for joint continuity
of all three residuals, including on the boundary of the parameter sets. -/
theorem family_residual_continuous {σ : ℝ} {U : Set CutoffPoint} (d : FirstJoinData)
    (cert : UpstreamControl d) (F : (c : U) → ColdPhaseArc σ c.val)
    (range : ∀ c, |fastPhysical d.modes (downstreamTrace (F c))| ≤ 8/10^16)
    (hq : Continuous (fun c => downstreamTrace (F c))) :
    Continuous (fun p : (fastFiber 1) × U => familyResidual d cert F range p.1 p.2) := by
  have q : Continuous (fun p : (fastFiber 1) × U => downstreamTrace (F p.2)) :=
    hq.comp continuous_snd
  have a : Continuous (fun p : (fastFiber 1) × U =>
      (⟨fastPhysical d.modes (downstreamTrace (F p.2)),range p.2⟩ : SectionTarget)) :=
    ((fastPhysical d.modes).continuous.comp q).subtype_mk _
  exact ((selected_transverse_continuous d cert).comp (continuous_fst.prodMk a)).sub
    ((other_modes_continuous d.modes).comp q)

end HopfSpec
