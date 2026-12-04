import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Add

noncomputable section
open Filter Set Metric
open scoped Topology NNReal
namespace HopfSpec.ParamPerron
variable {P E : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [CompleteSpace P]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The derivative solves the linearized fixed point equation in the same Banach space. -/
theorem fixed_strict {T : P × E → E} {g : P → E} {a : P}
    {D : (P × E) →L[ℝ] E} (ht : HasStrictFDerivAt T D (a,g a))
    (small : ‖D.comp (ContinuousLinearMap.inr ℝ P E)‖ < 1)
    (cont : ContinuousAt g a) (fixed : ∀ᶠ s in 𝓝 a, T (s,g s)=g s) :
    ∃ L : P →L[ℝ] E, HasStrictFDerivAt g L a ∧ ∀ h, L h = D (h,L h) := by
  let A := D.comp (ContinuousLinearMap.inr ℝ P E)
  have bij : Function.Bijective ((1-A) : E →L[ℝ] E) :=
    ContinuousLinearMap.isUnit_iff_bijective.mp (isUnit_one_sub_of_norm_lt_one small)
  let B := (ContinuousLinearMap.snd ℝ P E) - D
  let C := (ContinuousLinearMap.fst ℝ P E).prod B
  have vert (v : E) : B (0,v) = (1-A) v := rfl
  have dec (s : P) (v : E) : B (s,v)=B (s,0)+(1-A) v := by
    rw [←vert,←map_add]; congr 1; simp
  have inj : Function.Injective C := by
    rintro ⟨s,v⟩ ⟨t,w⟩ h
    have st : s=t := congrArg Prod.fst h
    subst t
    have e : B (s,v)=B (s,w) := congrArg Prod.snd h
    rw [dec s v,dec s w,add_left_cancel_iff] at e
    rw [bij.1 e]
  have surj : Function.Surjective C := by
    rintro ⟨s,w⟩
    obtain ⟨v,hv⟩ := bij.2 (w-B (s,0))
    refine ⟨(s,v),Prod.ext rfl ?_⟩
    change B (s,v)=w
    rw [dec,hv]; abel
  let e := ContinuousLinearEquiv.ofBijective C (LinearMap.ker_eq_bot.mpr inj)
    (LinearMap.range_eq_top.mpr surj)
  let F (p : P × E) := (p.1,p.2-T p)
  let b := (a,g a)
  have der : HasStrictFDerivAt F (e : (P × E) →L[ℝ] (P × E)) b :=
    (ContinuousLinearMap.fst ℝ P E).hasStrictFDerivAt.prodMk
      ((ContinuousLinearMap.snd ℝ P E).hasStrictFDerivAt.sub ht)
  have fbase : F b=(a,0) := Prod.ext rfl (sub_eq_zero.mpr fixed.self_of_nhds.symm)
  let inv := der.localInverse F e b
  have dinv : HasStrictFDerivAt inv (e.symm : (P × E) →L[ℝ] (P × E)) (a,0) :=
    fbase ▸ der.to_localInverse
  let graph (s : P) := (s,g s)
  have gr : Tendsto graph (𝓝 a) (𝓝 b) := tendsto_id.prodMk_nhds cont
  have eq : g =ᶠ[𝓝 a] (fun s => (inv (s,0)).2) := by
    filter_upwards [gr.eventually der.eventually_left_inverse,fixed] with s hs hf
    change inv (s,g s-T (s,g s))=(s,g s) at hs
    rw [hf,sub_self] at hs
    exact (congrArg Prod.snd hs).symm
  let L := (ContinuousLinearMap.snd ℝ P E).comp
    (e.symm.toContinuousLinearMap.comp (ContinuousLinearMap.inl ℝ P E))
  refine ⟨L,?_,?_⟩
  · exact (((ContinuousLinearMap.snd ℝ P E).hasStrictFDerivAt.comp a
      (dinv.comp a (ContinuousLinearMap.inl ℝ P E).hasStrictFDerivAt))).congr_of_eventuallyEq eq.symm
  · intro h
    have inv_id := e.apply_symm_apply (h,0)
    have fst : (e.symm (h,0)).1=h := congrArg Prod.fst inv_id
    have snd : (e.symm (h,0)).2 - D (e.symm (h,0))=0 := congrArg Prod.snd inv_id
    have pair : e.symm (h,0)=(h,L h) := Prod.ext fst rfl
    exact (sub_eq_zero.mp snd).trans (congrArg D pair)

/-- It suffices to compare the two paths actually used near the base.
The contraction estimate is needed only on those pairs. -/
theorem fixed_strict_of_half {T : P × E → E} {g : P → E} {a : P}
    {D : (P × E) →L[ℝ] E} (ht : HasStrictFDerivAt T D (a,g a))
    (small : ‖D.comp (ContinuousLinearMap.inr ℝ P E)‖ < 1)
    (fixed : ∀ᶠ s in 𝓝 a, T (s,g s)=g s)
    (half : ∀ᶠ s in 𝓝 a, dist (T (s,g s)) (T (s,g a)) ≤ dist (g s) (g a)/2) :
    ∃ L : P →L[ℝ] E, HasStrictFDerivAt g L a ∧ ∀ h, L h = D (h,L h) := by
  apply fixed_strict ht small _ fixed
  have rhs : ContinuousAt (fun s => T (s,g a)) a :=
    ht.continuousAt.comp (f := fun s : P => (s,g a)) (show ContinuousAt (fun s : P => (s,g a)) a from continuousAt_id.prodMk continuousAt_const)
  rw [Metric.continuousAt_iff] at rhs ⊢
  intro ε hε
  obtain ⟨δ,hδ,bd⟩ := rhs (ε/2) (half_pos hε)
  obtain ⟨ρ,hρ,conditions⟩ := Metric.eventually_nhds_iff.mp (fixed.and half)
  refine ⟨min δ ρ,lt_min hδ hρ,?_⟩
  intro s hs
  obtain ⟨he,hh⟩ := conditions (lt_of_lt_of_le hs (min_le_right _ _))
  have h := bd (lt_of_lt_of_le hs (min_le_left _ _))
  change dist (T (s,g a)) (T (a,g a)) < ε/2 at h
  rw [fixed.self_of_nhds] at h
  rw [he] at hh
  linarith only [h,hh,dist_triangle (g s) (T (s,g a)) (g a)]

/-- Uniform contraction on one set containing an open neighborhood of the base path
both bounds the vertical differential and controls the motion of the fixed point. -/
theorem fixed_on_set {T : P × E → E} {g : P → E} {a : P}
    {D : (P × E) →L[ℝ] E} (ht : HasStrictFDerivAt T D (a,g a)) {S : Set E}
    (inside : S ∈ 𝓝 (g a)) (paths : ∀ᶠ s in 𝓝 a, g s ∈ S)
    (lip : ∀ᶠ s in 𝓝 a, LipschitzOnWith (1/2 : ℝ≥0) (fun v => T (s,v)) S)
    (fixed : ∀ᶠ s in 𝓝 a, T (s,g s)=g s) :
    ∃ L : P →L[ℝ] E, HasStrictFDerivAt g L a ∧ ∀ h, L h = D (h,L h) := by
  have ins : HasFDerivAt (fun v : E => (a,v)) (ContinuousLinearMap.inr ℝ P E) (g a) :=
    (hasFDerivAt_const a _).prodMk (hasFDerivAt_id _)
  have partialD := ht.hasFDerivAt.comp (g a) ins
  have bd := partialD.le_of_lipschitzOn inside lip.self_of_nhds
  apply fixed_strict_of_half ht (bd.trans_lt (by norm_num)) fixed
  filter_upwards [lip,paths] with s ls gs
  have h := ls.dist_le_mul _ gs _ (mem_of_mem_nhds inside)
  change dist (T (s,g s)) (T (s,g a)) ≤ (↑((1:ℝ≥0)/2):ℝ)*_ at h
  push_cast at h
  linarith only [h]

/-- A fixed Green operator needs differentiability only of its data and forcing. -/
theorem green_fixed {Y : Type*} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    (G : Y →L[ℝ] E) {N : P × E → Y} {g : P → E} {a : P}
    {D : (P × E) →L[ℝ] Y} (hn : HasStrictFDerivAt N D (a,g a)) {S : Set E}
    (inside : S ∈ 𝓝 (g a)) (paths : ∀ᶠ s in 𝓝 a, g s ∈ S)
    (lip : ∀ᶠ s in 𝓝 a, LipschitzOnWith (1/2 : ℝ≥0) (fun v => G (N (s,v))) S)
    (fixed : ∀ᶠ s in 𝓝 a, G (N (s,g s))=g s) :
    ∃ L : P →L[ℝ] E, HasStrictFDerivAt g L a ∧ ∀ h, L h = G (D (h,L h)) :=
  fixed_on_set (G.hasStrictFDerivAt.comp (a,g a) hn) inside paths lip fixed

#print axioms green_fixed
#print axioms fixed_on_set
#print axioms fixed_strict_of_half
#print axioms fixed_strict
end HopfSpec.ParamPerron




