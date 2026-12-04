import Round2abChart
import Round2adInverse

noncomputable section
open Filter Topology
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes

/-- Invert the actual parameter-dependent free label while retaining the parameter.
The triangular inverse argument follows fixed_labels_of_trace. -/
theorem inverse_labels {f : Labels → CutoffPoint} {L : Labels →L[ℝ] CutoffPoint}
    {a : ℝ} {p : CutoffPoint} (der : HasStrictFDerivAt f L (a,p))
    (labels : ∀ᶠ q in 𝓝 p, f (a,q)=q) :
    ∃ (G : Labels → Labels) (B : Labels →L[ℝ] Labels),
      HasStrictFDerivAt G B (a,p) ∧ G (a,p)=(a,p) ∧
      (∀ᶠ q in 𝓝 (a,p), (G q).1=q.1 ∧ f (G q)=q.2) ∧
      ∀ᶠ v in 𝓝 p, G (a,v)=(a,v) := by
  let M := (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).prod L
  let F (q : Labels) : Labels := (q.1,f q)
  have hd : HasStrictFDerivAt F M (a,p) :=
    (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).hasStrictFDerivAt.prodMk
      der
  have ins : HasFDerivAt (fun q : CutoffPoint => (a,q))
      (ContinuousLinearMap.inr ℝ ℝ CutoffPoint) p :=
    (hasFDerivAt_const a p).prodMk (hasFDerivAt_id p)
  have hslice : HasFDerivAt (fun q : CutoffPoint => f (a,q))
      (L.comp (ContinuousLinearMap.inr ℝ ℝ CutoffPoint)) p :=
    der.hasFDerivAt.comp p ins
  have hlin : L.comp (ContinuousLinearMap.inr ℝ ℝ CutoffPoint) =
      ContinuousLinearMap.id ℝ CutoffPoint :=
    hslice.unique ((hasFDerivAt_id p).congr_of_eventuallyEq labels)
  have vert (h : CutoffPoint) : L (0,h) = h := DFunLike.congr_fun hlin h
  have add (s : ℝ) (h : CutoffPoint) : L (s,h) = L (s,0) + h := by
    rw [show (s,h) = ((s,0) : Labels) + (0,h) by simp, map_add,vert]
  have inj : Function.Injective M := by
    rintro ⟨s,x⟩ ⟨t,y⟩ e
    have h : s=t := congrArg Prod.fst e
    subst t
    have k : L (s,x)=L (s,y) := congrArg Prod.snd e
    rw [add s x,add s y,add_left_cancel_iff] at k
    rw [k]
  have surj : Function.Surjective M := by
    rintro ⟨s,w⟩
    refine ⟨(s,w-L (s,0)),Prod.ext rfl ?_⟩
    change L (s,w-L (s,0)) = w
    rw [add]
    abel
  let E := ContinuousLinearEquiv.ofBijective M (LinearMap.ker_eq_bot.mpr inj)
    (LinearMap.range_eq_top.mpr surj)
  have df : HasStrictFDerivAt F (E : Labels →L[ℝ] Labels) (a,p) := hd
  let G := df.localInverse F E (a,p)
  have base : F (a,p) = (a,p) := Prod.ext rfl labels.self_of_nhds
  have mid : G (a,p) = (a,p) := (congrArg G base).symm.trans df.localInverse_apply_image
  have dg : HasStrictFDerivAt G (E.symm : Labels →L[ℝ] Labels) (a,p) :=
    base ▸ df.to_localInverse
  refine ⟨G,_,dg,mid,?_,?_⟩
  · have h := df.eventually_right_inverse
    rw [base] at h
    filter_upwards [h] with q hq
    change ((G q).1,f (G q)) = q at hq
    exact ⟨(congrArg Prod.fst hq : ((G q).1,f (G q)).1=q.1),congrArg Prod.snd hq⟩
  · have ins' : ContinuousAt (fun v : CutoffPoint => (a,v)) p :=
      continuousAt_const.prodMk continuousAt_id
    filter_upwards [ins'.tendsto.eventually df.eventually_left_inverse,labels] with v hv hl
    exact (congrArg G (Prod.ext rfl hl : F (a,v) = (a,v))).symm.trans hv

#print axioms inverse_labels
end HopfSpec.MixedReport.Parametric
