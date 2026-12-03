import Round2vColdDerivative

noncomputable section
open Set Metric Filter
open scoped Topology ContDiff
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes

def E : ProfilePoint →L[ℝ] ProfilePoint := ContinuousLinearMap.pi
  ![(ContinuousLinearMap.proj 0 : ProfilePoint →L[ℝ] ℝ),ContinuousLinearMap.proj 1,
    total,ContinuousLinearMap.proj 3]

def F (y : ProfilePoint) : ProfilePoint :=
  ![20*gasMomentum (y 0) (y 1),20*y 0*gasEnergy (y 0) (y 1) (y 2) 0,
    0,-20*(y 0)^2*y 3]

theorem E_apply (h : ProfilePoint) : E h = ![h 0,h 1,h 2+h 3,h 3] := by
  ext k; fin_cases k <;> rfl

theorem encode_hasFDerivAt (x : ProfilePoint) : HasFDerivAt encode E x := by
  have he : encode = fun z => E z + encode 0 := by
    funext z k; rw [E_apply]; fin_cases k <;> simp [encode,add_comm]
  rw [he]; exact E.hasFDerivAt.add_const _

theorem F_smooth : ContDiff ℝ ∞ F := by
  apply contDiff_pi.mpr
  intro k; fin_cases k <;> simp [F,gasMomentum,gasEnergy,div_eq_mul_inv] <;>
    repeat' first | exact contDiff_const | exact contDiff_apply ℝ ℝ _ | apply ContDiff.mul | apply ContDiff.add | apply ContDiff.sub | apply ContDiff.neg

private theorem polynomial_conjugate (x : ProfilePoint) : E (polynomial x) = F (encode x) := by
  rw [E_apply]
  ext k; fin_cases k <;>
    simp [polynomial,F,encode,burntPoint,gasEnergy,diffusivity] <;> ring

theorem encoded_state (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ)) :
    solvesOn (fun _ => F) (fun s => encode (trajectory s x)) 0 (1/4) := by
  intro s hs
  have d := (encode_hasFDerivAt _).comp_hasDerivWithinAt s ((last_four_valid (arc i) hx).2.1 s hs)
  have eq := (locally_polynomial i hx hs).eq_of_nhds
  change baseField (trajectory s x) = polynomial (trajectory s x) at eq
  change HasDerivWithinAt _ (E (baseField (trajectory s x))) _ _ at d
  rw [eq, polynomial_conjugate] at d
  exact d

theorem encoded_tangent (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ)) (h : ProfilePoint) :
    solvesOn (fun s => fderiv ℝ F (encode (trajectory s x)))
      (fun s => E (fderiv ℝ (trajectory s) x h)) 0 (1/4) := by
  obtain ⟨V,_,dv,ode⟩ := (last_four_regular (arc i) hx).2
  intro s hs
  let y := trajectory s x
  have dh := E.hasFDerivAt.comp_hasDerivWithinAt s (ode h s hs)
  have ff := ((field_smooth (by exact (last_four_valid (arc i) hx).2.2 s hs :
    positive y)).differentiableAt (by simp)).hasFDerivAt
  have df := E.hasFDerivAt.comp y ff
  have dg := ((F_smooth.differentiable (by simp) _).hasFDerivAt).comp y (encode_hasFDerivAt y)
  have eg : (E ∘ baseField) =ᶠ[𝓝 y] (F ∘ encode) := by
    filter_upwards [locally_polynomial i hx hs] with z hz
    exact (congrArg E hz).trans (polynomial_conjugate z)
  have eq := df.fderiv.symm.trans (eg.fderiv_eq.trans dg.fderiv)
  have eqv := DFunLike.congr_fun eq (V s h)
  change E (fderiv ℝ baseField (trajectory s x) (V s h)) =
    fderiv ℝ F (encode (trajectory s x)) (E (V s h)) at eqv
  rw [eqv] at dh
  have agree : EqOn (fun r => E (fderiv ℝ (trajectory r) x h))
      (fun r => E (V r h)) (Icc 0 (1/4)) := by
    intro r hr; change E (fderiv ℝ (trajectory r) x h) = E (V r h); rw [(dv r hr).fderiv]
  change HasDerivWithinAt _ (fderiv ℝ F (encode (trajectory s x)) (E (fderiv ℝ (trajectory s) x h))) _ _
  rw [(dv s hs).fderiv]
  exact dh.congr agree (agree hs)

#print axioms E_apply
#print axioms encode_hasFDerivAt
#print axioms F_smooth
#print axioms encoded_state
#print axioms encoded_tangent
end HopfSpec.VolumeFlow.Cold
