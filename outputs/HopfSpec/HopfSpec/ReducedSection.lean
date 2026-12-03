import HopfSpec.SelectedSection
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Topology.Order.ProjIcc

noncomputable section
open Set Metric Filter
open scoped Topology
namespace HopfSpec

def selectedEntry (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) : CutoffPoint :=
  ![selectedFast d cert u,(u.1:ℝ)]

def selectedState (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :=
  sectionState d (selectedEntry d cert u)

/-- The other three modal coordinates after the fast projection has been prescribed. -/
def otherModes (b : SaddleBlocks) (q : ProfilePoint) : Fin 3 → ℝ :=
  fun i => (b.chart burntScale_pos.ne').symm q i.succ

theorem section_coordinates_eq_iff (b : SaddleBlocks) (x y : ProfilePoint) :
    x=y ↔ fastPhysical b x=fastPhysical b y ∧ otherModes b x=otherModes b y := by
  refine ⟨fun h => h ▸ ⟨rfl,rfl⟩,?_⟩
  obtain ⟨v,rfl⟩ := (b.chart burntScale_pos.ne').surjective x
  obtain ⟨w,rfl⟩ := (b.chart burntScale_pos.ne').surjective y
  rintro ⟨h,c⟩
  have e (i : Fin 3) : v i.succ=w i.succ := by
    simpa only [otherModes,ContinuousLinearEquiv.symm_apply_apply] using congrFun c i
  rw [fast_chart,fast_chart] at h
  change v 0+fastPlus b*v 2+fastMinus b*v 3=w 0+fastPlus b*w 2+fastMinus b*w 3 at h
  have e2 : v 2=w 2 := e 1
  have e3 : v 3=w 3 := e 2
  rw [e2,e3] at h
  apply congrArg (b.chart burntScale_pos.ne')
  funext i
  fin_cases i
  · exact add_right_cancel (add_right_cancel h)
  · exact e 0
  · exact e2
  · exact e3

theorem selected_state_continuous (d : FirstJoinData) (cert : UpstreamControl d) :
    Continuous (selectedState d cert) := by
  have par : Continuous (selectedEntry d cert) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact (selected_fast_lipschitz d cert).continuous
    · exact continuous_subtype_val.comp continuous_fst
  apply continuous_iff_continuousAt.mpr
  intro u
  have hp : selectedEntry d cert u ∈ closedBall blockCenter blockWidth :=
    fast_fiber_box.mpr ⟨(selected_fast_spec d cert u).1,u.1.property⟩
  exact (section_state_tangent d cert hp 0).1.continuousAt.comp par.continuousAt

theorem other_modes_continuous (b : SaddleBlocks) : Continuous (otherModes b) :=
  continuous_pi fun i => (continuous_apply i.succ).comp (b.chart burntScale_pos.ne').symm.continuous

theorem selected_transverse_continuous (d : FirstJoinData) (cert : UpstreamControl d) :
    Continuous (fun u => otherModes d.modes (selectedState d cert u)) :=
  (other_modes_continuous _).comp (selected_state_continuous d cert)

/-- With the prescribed projection of the downstream point, solving all four
matching equations on a slow fiber is equivalent to these three residuals vanishing. -/
theorem reduced_section_match_iff (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters)
    {q : ProfilePoint} (hq : fastPhysical d.modes q=(u.2:ℝ)) :
    (∃! t, t ∈ fastFiber 0 ∧ sectionState d ![t,(u.1:ℝ)]=q) ↔
      otherModes d.modes (selectedState d cert u)=otherModes d.modes q := by
  have hit := selected_fast_spec d cert u
  have identify {t : ℝ} (ht : t ∈ fastFiber 0) (eqn : sectionState d ![t,(u.1:ℝ)]=q) :
      t=selectedFast d cert u :=
    (selected_fast_eq_iff d cert u).mpr ⟨ht,(congrArg (fastPhysical d.modes) eqn).trans hq⟩
  constructor
  · rintro ⟨t,⟨ht,eqn⟩,_⟩
    have same := identify ht eqn
    rw [same] at eqn
    exact congrArg (otherModes d.modes) eqn
  · intro h
    have eqn := (section_coordinates_eq_iff d.modes (selectedState d cert u) q).mpr ⟨hit.2.trans hq.symm,h⟩
    exact ⟨selectedFast d cert u,⟨hit.1,eqn⟩,fun _ hw => identify hw.1 hw.2⟩

theorem full_section_match_exists_iff (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters)
    {q : ProfilePoint} (hq : fastPhysical d.modes q=(u.2:ℝ)) :
    (∃ t ∈ fastFiber 0, sectionState d ![t,(u.1:ℝ)]=q) ↔
      otherModes d.modes (selectedState d cert u)=otherModes d.modes q := by
  constructor
  · rintro ⟨t,ht,eqn⟩
    have same := (selected_fast_eq_iff d cert u).mpr ⟨ht,(congrArg (fastPhysical d.modes) eqn).trans hq⟩
    rw [same] at eqn
    exact congrArg (otherModes d.modes) eqn
  · exact fun h => ((reduced_section_match_iff d cert u hq).mpr h).exists

theorem selected_state_realization (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :
    ∃ w, solvesOn (fun _ => profileField leftParam) w 0 4 ∧
      w 0=d.left 0 (selectedEntry d cert u) ∧ w 4-burntPoint=selectedState d cert u ∧
      fastPhysical d.modes (w 4-burntPoint)=(u.2:ℝ) := by
  have h := selected_fast_spec d cert u
  have hp : selectedEntry d cert u ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨h.1,u.1.property⟩
  obtain ⟨w,ode,a,_,_,e⟩ := upstream_continuation d cert hp
  have tail := e (show (4:ℝ) ∈ Icc 3 4 from ⟨by norm_num,le_rfl⟩)
  have terminal : w 4-burntPoint=selectedState d cert u := by
    change w 4=burntPoint+d.forward (4-3) (outerNode d (selectedEntry d cert u)) at tail
    rw [tail,add_sub_cancel_left]; norm_num [selectedState,sectionState]
  exact ⟨w,ode,a ⟨le_rfl,zero_le_one⟩,terminal,(congrArg (fastPhysical d.modes) terminal).trans h.2⟩


def sectionRectangle : Set (ℝ × ℝ) := fastFiber 1 ×ˢ {a : ℝ | |a| ≤ 8/10^16}

private theorem slowEnds : blockCenter 1-blockWidth ≤ blockCenter 1+blockWidth := by
  linarith only [show 0 ≤ blockWidth by norm_num [blockWidth]]

private def targetCap (a : ℝ) : SectionTarget :=
  let r : ℝ := 8/10^16
  let q := projIcc (-r) r (by dsimp [r]; norm_num) a
  ⟨q,abs_le.mpr q.property⟩

/-- A continuous extension for stating the derivative relative to the closed rectangle. -/
def sectionInputs (v : ℝ × ℝ) : SectionParameters :=
  (projIcc _ _ slowEnds v.1,targetCap v.2)

theorem section_inputs_coe (u : SectionParameters) : sectionInputs ((u.1:ℝ),(u.2:ℝ))=u := by
  apply Prod.ext
  · apply Subtype.ext
    exact congrArg Subtype.val (projIcc_of_mem (h := slowEnds) u.1.property)
  · apply Subtype.ext
    change ((projIcc _ _ (by norm_num) (u.2:ℝ) : Icc (-(8/10^16:ℝ)) (8/10^16)) : ℝ) = (u.2:ℝ)
    rw [projIcc_of_mem (h := (show -(8/10^16:ℝ) ≤ 8/10^16 by norm_num)) (abs_le.mp u.2.property)]

private theorem inputs_continuous : Continuous sectionInputs := by
  have slow : Continuous (fun v : ℝ × ℝ => projIcc _ _ slowEnds v.1) := continuous_projIcc.comp continuous_fst
  have cap : Continuous targetCap := (continuous_subtype_val.comp
    (continuous_projIcc (a := -(8/10^16:ℝ)) (b := 8/10^16) (h := by norm_num))).subtype_mk _
  exact slow.prodMk (cap.comp continuous_snd)

def fastSectionLinear (d : FirstJoinData) (p : CutoffPoint) : CutoffPoint →L[ℝ] ℝ :=
  (fastPhysical d.modes).comp (fderiv ℝ (sectionState d) p)

private theorem lin_expand (L : CutoffPoint →L[ℝ] ℝ) (p : CutoffPoint) :
    L p=p 0*L ![1,0]+p 1*L ![0,1] := by
  have eqn : p=p 0 • (![1,0] : CutoffPoint)+p 1 • (![0,1] : CutoffPoint) := by
    funext i; fin_cases i <;> simp
  calc L p = L (p 0 • (![1,0] : CutoffPoint)+p 1 • (![0,1] : CutoffPoint)) := congrArg L eqn
       _ = _ := by simp only [map_add,map_smul,smul_eq_mul]

/-- Increments are ordered as (slow coordinate, prescribed amplitude). -/
def inverseEntryLinear (L : CutoffPoint →L[ℝ] ℝ) : (ℝ × ℝ) →L[ℝ] CutoffPoint :=
  LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
    toFun := fun h => ![(h.2-L ![0,1]*h.1)/L ![1,0],h.1]
    map_add' := by intro x y; funext i; fin_cases i <;> simp; ring
    map_smul' := by intro r x; funext i; fin_cases i <;> simp; ring }

theorem inverse_entry_linear_apply (L : CutoffPoint →L[ℝ] ℝ) (h : ℝ × ℝ) :
    inverseEntryLinear L h = ![(h.2-L ![0,1]*h.1)/L ![1,0],h.1] := rfl

private def parameterJacobian (L : CutoffPoint →L[ℝ] ℝ) (hL : L ![1,0] ≠ 0) :
    CutoffPoint ≃L[ℝ] (ℝ × ℝ) := LinearEquiv.toContinuousLinearEquiv (𝕜 := ℝ) {
    toFun := fun p => (p 1,L p)
    invFun := inverseEntryLinear L
    map_add' := by intro x y; simp
    map_smul' := by intro r x; simp
    left_inv := by
      intro p
      change ![(L p-L ![0,1]*p 1)/L ![1,0],p 1]=p
      rw [lin_expand L p]
      funext i; fin_cases i <;> simp
      field_simp; ring
    right_inv := by
      intro v
      apply Prod.ext
      · rfl
      · change L (inverseEntryLinear L v)=v.2
        rw [lin_expand,inverse_entry_linear_apply]
        simp; field_simp; ring }

theorem selected_partial_bounds (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :
    let L := fastSectionLinear d (selectedEntry d cert u)
    let G := Real.exp d.modes.gp
    G^4/2 ≤ L ![1,0] ∧ L ![1,0] ≤ 3*G^4/2 ∧ |L ![0,1]| ≤ (11/1000)*G^4 := by
  let t := selectedFast d cert u
  let p := selectedEntry d cert u
  have ht := (selected_fast_spec d cert u).1
  have hp : p ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨ht,u.1.property⟩
  have df := (section_state_tangent d cert hp 0).1
  have axis : HasDerivAt (fun s : ℝ => (![s,(u.1:ℝ)] : CutoffPoint)) (![1,0] : CutoffPoint) t := by
    apply hasDerivAt_pi.mpr; intro i; fin_cases i
    · exact hasDerivAt_id t
    · exact hasDerivAt_const t (u.1:ℝ)
  have ds := (fastPhysical d.modes).hasFDerivAt.comp_hasDerivAt t (df.hasFDerivAt.comp_hasDerivAt t axis)
  change HasDerivAt (sectionFast d u.1) (fastSectionLinear d p ![1,0]) t at ds
  have slow : HasDerivAt (fun s : ℝ => (![t,s] : CutoffPoint)) (![0,1] : CutoffPoint) (u.1:ℝ) := by
    apply hasDerivAt_pi.mpr; intro i; fin_cases i
    · exact hasDerivAt_const (u.1:ℝ) t
    · exact hasDerivAt_id (u.1:ℝ)
  have dz := (fastPhysical d.modes).hasFDerivAt.comp_hasDerivAt (u.1:ℝ) (df.hasFDerivAt.comp_hasDerivAt (u.1:ℝ) slow)
  change HasDerivAt (fun s => sectionFast d s t) (fastSectionLinear d p ![0,1]) (u.1:ℝ) at dz
  have bounds := (fast_section_derivative d cert u.1.property ht).2
  have sBound := (slow_section_derivative d cert ht u.1.property).2
  rw [ds.deriv] at bounds
  rw [dz.deriv] at sBound
  exact ⟨bounds.1,bounds.2,sBound⟩

private theorem parameter_fast_positive (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :
    0 < fastSectionLinear d (selectedEntry d cert u) ![1,0] :=
  lt_of_lt_of_le (by positivity) (selected_partial_bounds d cert u).1

/-- Relative Fréchet derivative of the selected two entrance coordinates on the
closed target rectangle, with the usual full derivative at interior points. -/
theorem selected_entry_derivative (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :
    HasFDerivWithinAt (fun v => selectedEntry d cert (sectionInputs v))
      (inverseEntryLinear (fastSectionLinear d (selectedEntry d cert u))) sectionRectangle ((u.1:ℝ),(u.2:ℝ)) := by
  let p := selectedEntry d cert u
  let a : ℝ × ℝ := ((u.1:ℝ),(u.2:ℝ))
  let g v := selectedEntry d cert (sectionInputs v)
  let f (q : CutoffPoint) := (q 1,fastPhysical d.modes (sectionState d q))
  let L := fastSectionLinear d p
  let J := parameterJacobian L (parameter_fast_positive d cert u).ne'
  have hp : p ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨(selected_fast_spec d cert u).1,u.1.property⟩
  have dg : Continuous g := by
    apply continuous_pi; intro i; fin_cases i
    · exact (selected_fast_lipschitz d cert).continuous.comp inputs_continuous
    · exact (continuous_subtype_val.comp continuous_fst).comp inputs_continuous
  have ga : g a=p := by dsimp only [g,a,p]; rw [section_inputs_coe]
  have df := (section_state_tangent d cert hp 0).1.hasFDerivAt
  have df' := ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 2 => ℝ) 1).hasFDerivAt (x := p)).prodMk
    ((fastPhysical d.modes).hasFDerivAt.comp p df)
  have jac : HasFDerivAt f J.toContinuousLinearMap p := df'
  have mem : a ∈ sectionRectangle := ⟨u.1.property,u.2.property⟩
  have inv : ∀ᶠ v in 𝓝[sectionRectangle] a, f (g v)=v := by
    filter_upwards [self_mem_nhdsWithin] with v hv
    let w : SectionParameters := (⟨v.1,hv.1⟩,⟨v.2,hv.2⟩)
    have eqn : sectionInputs v=w := section_inputs_coe w
    simp only [g,eqn]
    exact Prod.ext rfl (selected_fast_spec d cert w).2
  have hf : HasFDerivWithinAt f J.toContinuousLinearMap univ (g a) := ga ▸ jac.hasFDerivWithinAt
  have tend : Tendsto g (𝓝[sectionRectangle] a) (𝓝[univ] (g a)) := by
    rw [nhdsWithin_univ]; exact dg.continuousAt.continuousWithinAt
  exact HasFDerivWithinAt.of_local_left_inverse (f' := J) tend hf mem inv


theorem selected_state_derivative (d : FirstJoinData) (cert : UpstreamControl d) (u : SectionParameters) :
    let p := selectedEntry d cert u
    HasFDerivWithinAt (fun v => selectedState d cert (sectionInputs v))
      ((fderiv ℝ (sectionState d) p).comp (inverseEntryLinear (fastSectionLinear d p)))
      sectionRectangle ((u.1:ℝ),(u.2:ℝ)) := by
  let p := selectedEntry d cert u
  have hp : p ∈ closedBall blockCenter blockWidth := fast_fiber_box.mpr ⟨(selected_fast_spec d cert u).1,u.1.property⟩
  have df := (section_state_tangent d cert hp 0).1.hasFDerivAt
  have h : selectedEntry d cert (sectionInputs ((u.1:ℝ),(u.2:ℝ)))=p := by rw [section_inputs_coe]
  have localD : HasFDerivAt (sectionState d) (fderiv ℝ (sectionState d) p)
      (selectedEntry d cert (sectionInputs ((u.1:ℝ),(u.2:ℝ)))) := by rw [h]; exact df
  exact localD.comp_hasFDerivWithinAt (f := fun v => selectedEntry d cert (sectionInputs v))
    ((u.1:ℝ),(u.2:ℝ)) (selected_entry_derivative d cert u)

theorem selected_tangent_projection (d : FirstJoinData) (cert : UpstreamControl d)
    (u : SectionParameters) (h : ℝ × ℝ) :
    let p := selectedEntry d cert u
    fastPhysical d.modes (fderiv ℝ (sectionState d) p (inverseEntryLinear (fastSectionLinear d p) h))=h.2 := by
  let L := fastSectionLinear d (selectedEntry d cert u)
  let J := parameterJacobian L (parameter_fast_positive d cert u).ne'
  exact congrArg Prod.snd (J.apply_symm_apply h)

end HopfSpec
