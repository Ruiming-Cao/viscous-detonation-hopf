import Round2abPhysical

noncomputable section
open Filter Topology
namespace HopfSpec.MixedReport.Parametric

/-- Impose the archived endpoint maps on the whole base slice while keeping the given
parameter-dependent physical map at every other parameter. All maps use burnt-relative units. -/
def pinEndpoints (H : ℝ → SegmentEndpoints) (a : ℝ) : SegmentEndpoints :=
  if a=leftParam then physicalEndpoints else H a

theorem pinEndpoints_base (H : ℝ → SegmentEndpoints) : pinEndpoints H leftParam=physicalEndpoints := by
  simp [pinEndpoints]

theorem pinEndpoints_germ (H : ℝ → SegmentEndpoints) (i : Fin 676) (x : ProfilePoint)
    (base : ∀ᶠ y in 𝓝 x, H leftParam i y=physicalEndpoints i y) :
    ∀ᶠ q : ℝ × ProfilePoint in 𝓝 (leftParam,x), pinEndpoints H q.1 i q.2=H q.1 i q.2 := by
  filter_upwards [(continuous_snd.tendsto (leftParam,x)).eventually base] with q h
  by_cases e : q.1=leftParam
  · simpa only [pinEndpoints,e,if_pos rfl] using h.symm
  · simp only [pinEndpoints,if_neg e]

theorem pinEndpoints_strict (H : ℝ → SegmentEndpoints) (i : Fin 676) (x : ProfilePoint)
    {D : (ℝ × ProfilePoint) →L[ℝ] ProfilePoint}
    (derivative : HasStrictFDerivAt (fun q : ℝ × ProfilePoint => H q.1 i q.2) D (leftParam,x))
    (base : ∀ᶠ y in 𝓝 x, H leftParam i y=physicalEndpoints i y) :
    HasStrictFDerivAt (fun q : ℝ × ProfilePoint => pinEndpoints H q.1 i q.2) D (leftParam,x) :=
  derivative.congr_of_eventuallyEq ((pinEndpoints_germ H i x base).mono fun _ h => h.symm)

/-- The quarter maps have finitely many distinct entrances, so their germs give a
single common neighborhood for the complete matching system, including the last shift. -/
theorem pin_conditions_germ (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint)
    (H : ℝ → SegmentEndpoints) (z : RowArray)
    (base : ∀ i : Fin 676, ∀ᶠ y in 𝓝 (nodes z i.castSucc), H leftParam i y=physicalEndpoints i y) :
    ∀ᶠ p : Domain in 𝓝 (leftParam,z),
      systemConditions (b p.1) (X p.1) (recenteredEndpoints (pinEndpoints H p.1)) p.2 ↔
      systemConditions (b p.1) (X p.1) (recenteredEndpoints (H p.1)) p.2 := by
  have allRows : ∀ᶠ p : Domain in 𝓝 (leftParam,z), ∀ i : Fin 676,
      recenteredEndpoints (pinEndpoints H p.1) i (nodes p.2 i.castSucc) =
        recenteredEndpoints (H p.1) i (nodes p.2 i.castSucc) := by
    apply eventually_all.mpr
    intro i
    have atNode := (node_pair_strict i.castSucc (leftParam,z)).continuousAt.tendsto
    filter_upwards [atNode.eventually (pinEndpoints_germ H i _ (base i))] with p h
    change pinEndpoints H p.1 i (nodes p.2 i.castSucc)=H p.1 i (nodes p.2 i.castSucc) at h
    simp only [recenteredEndpoints,h]
  filter_upwards [allRows] with p hp
  constructor
  · rintro ⟨left,jumps,phase,cold⟩
    exact ⟨left,fun i => (hp i).symm.trans (jumps i),phase,cold⟩
  · rintro ⟨left,jumps,phase,cold⟩
    exact ⟨left,fun i => (hp i).trans (jumps i),phase,cold⟩

theorem unpin_branch (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint)
    (H : ℝ → SegmentEndpoints) (z : RowArray) (g : ℝ → RowArray)
    (base : ∀ i : Fin 676, ∀ᶠ y in 𝓝 (nodes z i.castSucc), H leftParam i y=physicalEndpoints i y)
    (val : g leftParam=z) (cont : ContinuousAt g leftParam)
    (root : ∀ᶠ a in 𝓝 leftParam,
      systemConditions (b a) (X a) (recenteredEndpoints (pinEndpoints H a)) (g a))
    (unique : ∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (b p.1) (X p.1)
      (recenteredEndpoints (pinEndpoints H p.1)) p.2 → p.2=g p.1) :
    (∀ᶠ a in 𝓝 leftParam, systemConditions (b a) (X a) (recenteredEndpoints (H a)) (g a)) ∧
    (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (b p.1) (X p.1)
      (recenteredEndpoints (H p.1)) p.2 → p.2=g p.1) := by
  have joint := pin_conditions_germ b X H z base
  have path : Tendsto (fun a => (a,g a)) (𝓝 leftParam) (𝓝 (leftParam,z)) := by
    rw [←val]
    exact tendsto_id.prodMk_nhds cont
  constructor
  · filter_upwards [root,path.eventually joint] with a h eqn
    exact eqn.mp h
  · filter_upwards [unique,joint] with p h eqn
    exact fun hp => h (eqn.mpr hp)

end HopfSpec.MixedReport.Parametric
