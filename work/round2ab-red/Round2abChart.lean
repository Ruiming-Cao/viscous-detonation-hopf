import Round2aaPhysical
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv

noncomputable section
open Filter Topology
namespace HopfSpec.MixedReport.Parametric
open LeftFrame

abbrev Labels := ℝ × CutoffPoint

theorem fixed_free_strict (b : SaddleBlocks) (p : ℝ × ProfilePoint) :
    HasStrictFDerivAt (fun q : ℝ × ProfilePoint => free b q.2)
      ((free b).comp (ContinuousLinearMap.snd ℝ ℝ ProfilePoint)) p :=
  ((free b).comp (ContinuousLinearMap.snd ℝ ℝ ProfilePoint)).hasStrictFDerivAt

/-- Change modal coordinates for the whole path, retaining its physical values. -/
def changeModes (b c : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (label : CutoffPoint → CutoffPoint) (t : ℝ) (p : CutoffPoint) :=
  (c.chart burntScale_pos.ne').symm (b.chart burntScale_pos.ne' (X t (label p)))

theorem changeModes_physical (b c : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (label : CutoffPoint → CutoffPoint) (t : ℝ) (p : CutoffPoint) :
    c.chart burntScale_pos.ne' (changeModes b c X label t p) =
      b.chart burntScale_pos.ne' (X t (label p)) := by
  exact (c.chart burntScale_pos.ne').apply_symm_apply _

/-- At the original parameter the free labels give a local right inverse. -/
theorem base_label_identity {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p ∈ U) :
    ∀ᶠ q in 𝓝 p, free b (trace b X q) = q := by
  filter_upwards [Metric.isOpen_ball.mem_nhds hp] with q hq
  exact (fr.2.2 q hq).2.1

/-- A jointly strictly differentiable physical trace can be reparametrized by labels in the
fixed reference chart. The two eventual inverse identities retain the old physical trace
and identify the new label of each point. -/
theorem fixed_labels_of_trace (b : SaddleBlocks) (T : Labels → ProfilePoint)
    (a : ℝ) (p : CutoffPoint) {D : Labels →L[ℝ] ProfilePoint}
    (ht : HasStrictFDerivAt T D (a,p))
    (labels : ∀ᶠ q in 𝓝 p, free b (T (a,q)) = q) :
    ∃ (S : Labels → ProfilePoint) (B : Labels →L[ℝ] ProfilePoint),
      HasStrictFDerivAt S B (a,p) ∧ S (a,p) = T (a,p) ∧
      (∀ᶠ q : Labels in 𝓝 (a,p), free b (S q) = q.2) ∧
      (∀ᶠ q : Labels in 𝓝 (a,p), S (q.1,free b (T q)) = T q) ∧
      (∀ᶠ q : Labels in 𝓝 (a,p), ∃ r, S q = T (q.1,r)) := by
  let L := (free b).comp D
  let M := (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).prod L
  let F (q : Labels) : Labels := (q.1,free b (T q))
  have hd : HasStrictFDerivAt F M (a,p) :=
    (ContinuousLinearMap.fst ℝ ℝ CutoffPoint).hasStrictFDerivAt.prodMk
      ((free b).hasStrictFDerivAt.comp (a,p) ht)
  have ins : HasFDerivAt (fun q : CutoffPoint => (a,q))
      (ContinuousLinearMap.inr ℝ ℝ CutoffPoint) p :=
    (hasFDerivAt_const a p).prodMk (hasFDerivAt_id p)
  have hslice : HasFDerivAt (fun q : CutoffPoint => free b (T (a,q)))
      (L.comp (ContinuousLinearMap.inr ℝ ℝ CutoffPoint)) p :=
    ((free b).hasFDerivAt.comp (a,p) ht.hasFDerivAt).comp p ins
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
  have ht' : HasStrictFDerivAt T D (G (a,p)) := by rw [mid]; exact ht
  have right := df.eventually_right_inverse
  rw [base] at right
  refine ⟨T ∘ G,_, ht'.comp (a,p) dg,congrArg T mid,?_,?_,?_⟩
  · exact right.mono fun q h => congrArg Prod.snd h
  · exact df.eventually_left_inverse.mono fun q h => congrArg T h
  · filter_upwards [right] with q hq
    have fst := congrArg (fun w : Labels => w.1) hq
    change (G q).1 = q.1 at fst
    exact ⟨(G q).2,congrArg T (Prod.ext fst rfl : G q=(q.1,(G q).2))⟩

/-- The archived two row functionals still test the graph in the fixed chart at the
new parameter, once the new physical graph has the fixed free labels. -/
theorem fixed_graphRows_zero_iff (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (hm : b.matrix = burntJacobian leftParam) (x : ProfilePoint)
    (labels : free b (trace b X (free b x)) = free b x) :
    graphRows b X frozenLeft x = 0 ↔ x = trace b X (free b x) := by
  constructor
  · intro zero
    exact sub_eq_zero.mp (frozenLeft_separates hm _ (by rw [map_sub,labels,sub_self]) zero)
  · intro h
    unfold graphRows
    rw [sub_eq_zero.mpr h,map_zero]

end HopfSpec.MixedReport.Parametric
