import Restart1Superposition
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Topology.MetricSpace.Thickening

noncomputable section
open Set Filter Metric BoundedContinuousFunction
open scoped Topology NNReal ContDiff Manifold BoundedContinuousFunction
namespace HopfSpec.ParamPerron
variable {ι E Y : Type*} [TopologicalSpace ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

theorem cutoff_forcing {F : E → Y} {O S : Set E} (ho : IsOpen O) (hc : IsCompact S)
    (so : S ⊆ O) (df : ∀ x ∈ O, ContDiffAt ℝ ∞ F x) :
    ∃ (G : E → Y) (K H : ℝ≥0), LipschitzWith K G ∧ LipschitzWith H (fderiv ℝ G) ∧
      Differentiable ℝ G ∧ G =ᶠ[𝓝ˢ S] F := by
  obtain ⟨L,hL,si,lo⟩ := exists_compact_between hc ho so
  obtain ⟨φ,one,zero,_⟩ := exists_smooth_one_nhds_of_subset_interior 𝓘(ℝ,E) hc.isClosed si
  let G (x : E) := φ x • F x
  have off {x} (hx : x ∉ L) : G x=0 := by simp [G,zero x hx]
  have gs : ContDiff ℝ ∞ G := contDiff_iff_contDiffAt.mpr fun x => by
    by_cases hx : x ∈ L
    · exact φ.contMDiff.contDiff.contDiffAt.smul (df x (lo hx))
    · apply (contDiffAt_const (c := (0:Y))).congr_of_eventuallyEq
      filter_upwards [hL.isClosed.isOpen_compl.mem_nhds hx] with y hy using off hy
  have gc : HasCompactSupport G := by
    apply hL.of_isClosed_subset (isClosed_tsupport G)
    apply closure_minimal _ hL.isClosed
    exact fun _ hx => by_contra (fun h => hx (off h))
  have ag : G =ᶠ[𝓝ˢ S] F := by filter_upwards [one] with y hy; simp [G,hy]
  obtain ⟨K,lf⟩ := ContDiff.lipschitzWith_of_hasCompactSupport gc gs (by simp)
  have cd : ContDiff ℝ 1 (fderiv ℝ G) := gs.fderiv_right (WithTop.coe_le_coe.mpr le_top)
  obtain ⟨H,ld⟩ := ContDiff.lipschitzWith_of_hasCompactSupport (gc.fderiv ℝ) cd le_rfl
  exact ⟨G,K,H,lf,ld,gs.differentiable (by simp),ag⟩

/-- A smooth local forcing on an open neighborhood of a compact set of path values
induces a strictly differentiable forcing on an open neighborhood in sup norm. -/
theorem local_superposition {F : E → Y} {O S : Set E} (ho : IsOpen O) (hc : IsCompact S)
    (so : S ⊆ O) (df : ∀ x ∈ O, ContDiffAt ℝ ∞ F x) (u : ι →ᵇ E) (hu : ∀ i, u i ∈ S) :
    ∃ (N : (ι →ᵇ E) → (ι →ᵇ Y)) (D : (ι →ᵇ E) →L[ℝ] (ι →ᵇ Y)),
      HasStrictFDerivAt N D u ∧ (∀ᶠ v in 𝓝 u, ∀ i, N v i=F (v i)) ∧
      ∀ h i, D h i=fderiv ℝ F (u i) (h i) := by
  obtain ⟨G,K,H,lf,ld,dg,ag⟩ := cutoff_forcing ho hc so df
  obtain ⟨δ,dp,small⟩ := hc.exists_cthickening_subset_open isOpen_interior
    (subset_interior_iff_mem_nhdsSet.mpr ag)
  refine ⟨_,_,superposition_strict G (fderiv ℝ G) lf ld (fun x => (dg x).hasFDerivAt) u,?_,?_⟩
  · filter_upwards [ball_mem_nhds u dp] with v hv i
    have m : v i ∈ cthickening δ S := closedBall_subset_cthickening (hu i) δ
      ((dist_coe_le_dist (f := v) (g := u) i).trans (mem_ball.mp hv).le)
    exact (interior_subset (s := {x | G x=F x}) (small m))
  · intro h i
    have eq := ag.filter_mono (nhds_le_nhdsSet (hu i))
    exact DFunLike.congr_fun eq.fderiv_eq (h i)

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- Embed a parameter as a constant time path alongside the varying state path. -/
def paramPath : (P × (ι →ᵇ E)) →L[ℝ] (ι →ᵇ (P × E)) := by
  let f (w : P × (ι →ᵇ E)) : ι →ᵇ (P × E) := ofNormedAddCommGroup
    (fun i => (w.1,w.2 i)) (continuous_const.prodMk w.2.continuous) ‖w‖
    (fun i => max_le_max le_rfl (w.2.norm_coe_le_norm i))
  let l : (P × (ι →ᵇ E)) →ₗ[ℝ] (ι →ᵇ (P × E)) := {
    toFun := f
    map_add' := by intro x y; rfl
    map_smul' := by intro r x; rfl }
  apply l.mkContinuous 1
  intro w
  rw [one_mul]
  exact (BoundedContinuousFunction.norm_le (norm_nonneg w)).mpr fun i =>
    max_le_max le_rfl (w.2.norm_coe_le_norm i)

omit [FiniteDimensional ℝ E] in
theorem paramPath_apply (w : P × (ι →ᵇ E)) (i : ι) : paramPath w i=(w.1,w.2 i) := rfl

/-- Uniform equality on an entire fixed state set, even for paths far from the chosen
base path. This permits the contraction estimate to be used before continuity of fixed
points in the parameter has been established. -/
theorem param_forcing [FiniteDimensional ℝ P] {F : P × E → Y} {O : Set (P × E)}
    {a : P} {S : Set E} (ho : IsOpen O) (hc : IsCompact S) (so : {a} ×ˢ S ⊆ O)
    (df : ∀ x ∈ O, ContDiffAt ℝ ∞ F x) :
    ∃ N : P × (ι →ᵇ E) → (ι →ᵇ Y),
      (∀ w, ∃ D : (P × (ι →ᵇ E)) →L[ℝ] (ι →ᵇ Y), HasStrictFDerivAt N D w) ∧
      ∀ᶠ b in 𝓝 a, ∀ u : ι →ᵇ E, (∀ i,u i ∈ S) → ∀ i,N (b,u) i = F (b,u i) := by
  have cs : IsCompact ({a} ×ˢ S) := isCompact_singleton.prod hc
  obtain ⟨G,K,H,lf,ld,dg,ag⟩ := cutoff_forcing ho cs so df
  let N := (BoundedContinuousFunction.comp G lf) ∘ (paramPath (ι:=ι) (E:=E) (P:=P))
  refine ⟨N,fun w => ⟨_,(superposition_strict G _ lf ld (fun y => (dg y).hasFDerivAt)
      (paramPath w)).comp w (paramPath (ι:=ι) (E:=E) (P:=P)).hasStrictFDerivAt⟩,?_⟩
  obtain ⟨δ,dp,small⟩ := cs.exists_cthickening_subset_open isOpen_interior
    (subset_interior_iff_mem_nhdsSet.mpr ag)
  filter_upwards [ball_mem_nhds a dp] with b hb u hu i
  have center : (a,u i) ∈ {a} ×ˢ S := ⟨rfl,hu i⟩
  have near : (b,u i) ∈ closedBall (a,u i) δ := by
    simpa [mem_closedBall,Prod.dist_eq,dp.le] using (mem_ball.mp hb).le
  exact (interior_subset (s := {z | G z=F z}) (small (closedBall_subset_cthickening center δ near)))

#print axioms param_forcing
#print axioms local_superposition
end HopfSpec.ParamPerron



