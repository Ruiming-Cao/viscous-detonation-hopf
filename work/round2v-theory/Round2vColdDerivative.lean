import Round2sCold
import Round2rDerivativeRows

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes MixedReport

/-- The conserved linear functional on the two chemical coordinates. -/
def total : ProfilePoint →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj 2 : ProfilePoint →L[ℝ] ℝ) + ContinuousLinearMap.proj 3

/-- On the boundary of each frozen ball its interior still determines every
ambient derivative, since the closed ball is convex and has positive radius. -/
theorem tangent_total (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ))
    {t : ℝ} (ht : t ∈ Icc 0 (1/4)) (h : ProfilePoint) :
    fderiv ℝ (trajectory t) x h 2 + fderiv ℝ (trajectory t) x h 3 = h 2 + h 3 := by
  let n := tailNode (arc i)
  let s := closedBall (center n) (radius n : ℝ)
  have xs : x ∈ s := by simpa only [s,n,mem_closedBall,dist_eq_norm] using hx
  have pos : 0 < (radius n : ℝ) := Rat.cast_pos.mpr (radius_pos n)
  have int : (interior s).Nonempty := ⟨center n, mem_interior_iff_mem_nhds.mpr
    (closedBall_mem_nhds _ pos)⟩
  have ud : UniqueDiffWithinAt ℝ s x := uniqueDiffOn_convex (convex_closedBall _ _) int x xs
  obtain ⟨V,_,dv,_⟩ := (last_four_regular (arc i) hx).2
  have d := dv t ht
  have comp := (total.hasFDerivAt.comp x d).hasFDerivWithinAt (s:=s)
  have same : EqOn total (total ∘ trajectory t) s := by
    intro y hy
    exact (sum_conserved i (by simpa only [s,n,mem_closedBall,dist_eq_norm] using hy) ht).symm
  have cmp := comp.congr' same xs
  have eqn := cmp.fderivWithin ud
  rw [total.hasFDerivAt.hasFDerivWithinAt.fderivWithin ud] at eqn
  rw [d.fderiv]
  exact (DFunLike.congr_fun eqn h).symm

theorem cold_endpoint_column (i : Fin 2) {x : ProfilePoint}
    (hx : ‖x-center (tailNode (arc i))‖ ≤ (radius (tailNode (arc i)):ℝ)) (l : Fin 4) :
    let L := fderiv ℝ (physicalEndpoints (fourArc (arc i))) x
    L (PhysicalMatching.axis l) 2 + L (PhysicalMatching.axis l) 3 =
      (if l=2 then 1 else 0)+(if l=3 then 1 else 0) := by
  have h : ¬(fourArc (arc i)).val < 672 := by change ¬672+_ < 672; omega
  simpa only [physicalEndpoints,if_neg h,PhysicalMatching.axis] using
    tangent_total i hx (t:=1/4) (right_mem_Icc.mpr (by norm_num)) (PhysicalMatching.axis l)

#print axioms tangent_total
#print axioms cold_endpoint_column
end HopfSpec.VolumeFlow.Cold
