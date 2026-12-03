import Round2qPhysical
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
noncomputable section
open Filter Topology
namespace HopfSpec.MixedReport.Parametric
open LeftArc.WeightedBatch

abbrev Domain := ℝ × RowArray

theorem local_branch (R : Domain → RowArray) (a : ℝ) (z : RowArray)
    (root : R (a,z) = 0) {D : Domain →L[ℝ] RowArray}
    (smooth : HasStrictFDerivAt R D (a,z))
    (regular : Function.Bijective (fderiv ℝ (fun y => R (a,y)) z)) :
    ∃ g : ℝ → RowArray, g a = z ∧ ContinuousAt g a ∧
      (∀ᶠ s in 𝓝 a, R (s,g s) = 0) ∧
      (∀ᶠ p : Domain in 𝓝 (a,z), R p = 0 → p.2 = g p.1) := by
  let I := ContinuousLinearMap.inr ℝ ℝ RowArray
  have insert : HasFDerivAt (fun y : RowArray => (a,y)) I z := by
    exact (hasFDerivAt_const a z).prodMk (hasFDerivAt_id z)
  have vert (h : RowArray) : fderiv ℝ (fun y => R (a,y)) z h = D (0,h) := by
    have hd := (smooth.hasFDerivAt.comp z insert).fderiv
    exact DFunLike.congr_fun hd h
  let T := (ContinuousLinearMap.fst ℝ ℝ RowArray).prod D
  have inj : Function.Injective T := by
    rintro ⟨s,x⟩ ⟨t,y⟩ e
    have h : s=t := congrArg Prod.fst e
    subst t
    have e' : D (s,x)=D (s,y) := congrArg Prod.snd e
    have px : (s,x) = ((s,0):Domain) + (0,x) := by simp
    have py : (s,y) = ((s,0):Domain) + (0,y) := by simp
    rw [px,py,map_add,map_add,add_left_cancel_iff,←vert,←vert] at e'
    rw [regular.1 e']
  have surj : Function.Surjective T := by
    rintro ⟨s,w⟩
    obtain ⟨x,hx⟩ := regular.2 (w-D (s,0))
    refine ⟨(s,x),Prod.ext rfl ?_⟩
    change D (s,x)=w
    rw [show (s,x)=((s,0):Domain)+(0,x) by simp,map_add,←vert,hx]
    abel
  let E := ContinuousLinearEquiv.ofBijective T
    (LinearMap.ker_eq_bot.mpr inj) (LinearMap.range_eq_top.mpr surj)
  let F (p : Domain) : Domain := (p.1,R p)
  have df : HasStrictFDerivAt F (E : Domain →L[ℝ] Domain) (a,z) :=
    (ContinuousLinearMap.fst ℝ ℝ RowArray).hasStrictFDerivAt.prodMk smooth
  let G := df.localInverse F E (a,z)
  have base : F (a,z) = (a,0) := Prod.ext rfl root
  have mid : G (a,0)=(a,z) := base ▸ df.localInverse_apply_image
  have input : Tendsto (fun s : ℝ => (s,(0:RowArray))) (𝓝 a) (𝓝 (F (a,z))) := by
    rw [base]; exact tendsto_id.prodMk_nhds tendsto_const_nhds
  refine ⟨fun s => (G (s,0)).2,congrArg Prod.snd mid,?_,?_,?_⟩
  · change Tendsto (fun s : ℝ => (G (s,0)).2) (𝓝 a) (𝓝 (G (a,0)).2)
    rw [mid]
    exact (continuous_snd.tendsto (a,z)).comp (df.localInverse_tendsto.comp input)
  · filter_upwards [input.eventually df.eventually_right_inverse] with s hs
    change F (G (s,0))=(s,0) at hs
    have fst : (G (s,0)).1=s := congrArg Prod.fst hs
    have snd : R (G (s,0))=0 := congrArg Prod.snd hs
    have same : G (s,0) = (s,(G (s,0)).2) := Prod.ext fst rfl
    exact (congrArg R same).symm.trans snd
  · filter_upwards [df.eventually_left_inverse] with p hp
    intro h
    change G (p.1,R p)=p at hp
    rw [h] at hp
    exact (congrArg Prod.snd hp).symm

theorem matching_branch (b : ℝ → SaddleBlocks) (X : ℝ → ℝ → CutoffPoint → ProfilePoint)
    (H : ℝ → SegmentEndpoints) (a : ℝ) (z : RowArray)
    (root : systemConditions (b a) (X a) (recenteredEndpoints (H a)) z)
    {D : Domain →L[ℝ] RowArray}
    (smooth : HasStrictFDerivAt (fun p : Domain =>
      systemResidual (b p.1) (X p.1) (recenteredEndpoints (H p.1)) p.2) D (a,z))
    (regular : Function.Bijective (fderiv ℝ (systemResidual (b a) (X a) (recenteredEndpoints (H a))) z)) :
    ∃ g : ℝ → RowArray, g a=z ∧ ContinuousAt g a ∧
      (∀ᶠ s in 𝓝 a, systemConditions (b s) (X s) (recenteredEndpoints (H s)) (g s)) ∧
      (∀ᶠ p : Domain in 𝓝 (a,z), systemConditions (b p.1) (X p.1)
        (recenteredEndpoints (H p.1)) p.2 → p.2=g p.1) := by
  simpa only [system_zero_iff] using local_branch _ a z ((system_zero_iff ..).mpr root) smooth regular

end HopfSpec.MixedReport.Parametric
