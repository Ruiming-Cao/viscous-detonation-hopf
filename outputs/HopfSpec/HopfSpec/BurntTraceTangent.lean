import HopfSpec.BurntTraceIncrements
import HopfSpec.TraceRegularity

noncomputable section
open Set Metric Filter
open scoped Topology NNReal
namespace HopfSpec

/-- On an explicit open ball the actual trace is differentiable at every
parameter. Its derivative is Lipschitz there and its projection is the identity. -/
theorem burnt_trace_tangent {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ (b : SaddleBlocks) (G : CutoffPoint → ProfilePoint) (M : ℝ≥0),
      b.matrix = burntJacobian a ∧
      (∀ p, 2*‖p‖ ≤ burntRadius →
        (∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
          burntCoords (b.chart burntScale_pos.ne') w 0 = G p) ∧
        G p 0 = p 0 ∧ G p 2 = p 1) ∧
      let U := ball (0 : CutoffPoint) (burntRadius/4)
      LipschitzOnWith M (fderiv ℝ G) U ∧
      (∀ p ∈ U, ∀ q ∈ U, ‖fderiv ℝ G p - fderiv ℝ G q‖ ≤ 1/2000) ∧
      ∀ p ∈ U, HasFDerivAt G (fderiv ℝ G p) p ∧
        ∀ v, ‖fderiv ℝ G p v‖ = ‖v‖ ∧
          fderiv ℝ G p v 0 = v 0 ∧ fderiv ℝ G p v 2 = v 1 ∧
          |fderiv ℝ G p v 1| ≤ ‖v‖/4000 ∧ |fderiv ℝ G p v 3| ≤ ‖v‖/4000 := by
  obtain ⟨b,G,M,hm,graph,lip,negLip,mixed⟩ := burnt_trace_increments ha
  let U := ball (0 : CutoffPoint) (burntRadius/4)
  obtain ⟨d,variation⟩ := trace_regularity_of_increments isOpen_ball lip mixed
  let D := fderiv ℝ G
  have small p (hp : p ∈ U) (i : Fin 4) (hi : i=1 ∨ i=3) (v : CutoffPoint) :
      |D p v i| ≤ ‖v‖/4000 := by
    let L := (ContinuousLinearMap.proj i : ProfilePoint →L[ℝ] ℝ).comp (D p)
    have hd : HasFDerivAt (fun q => G q i) L p := hasFDerivAt_pi'.mp (d p hp).1 i
    have bound := hd.le_of_lipschitzOn (isOpen_ball.mem_nhds hp) (negLip i hi)
    have b' : ‖L‖ ≤ (1/4000:ℝ) := bound
    exact (L.le_opNorm v).trans (by linarith only [mul_le_mul_of_nonneg_right b' (norm_nonneg v)])

  have same q (hq : q ∈ U) : G q 0 = q 0 ∧ G q 2 = q 1 :=
    (graph q (by linarith only [mem_ball_zero_iff.mp hq,show 0 ≤ burntRadius by norm_num [burntRadius]])).2
  have proj p (hp : p ∈ U) (i : Fin 4) (j : Fin 2) (h : ∀ q ∈ U, G q i=q j) (v : CutoffPoint) :
      fderiv ℝ G p v i = v j := by
    have eqn : (fun q : CutoffPoint => q j) =ᶠ[𝓝 p] (fun q => G q i) := by
      filter_upwards [isOpen_ball.mem_nhds hp] with q hq using (h q hq).symm
    have du := ((hasFDerivAt_pi'.mp (d p hp).1 i).congr_of_eventuallyEq eqn).unique
      (hasFDerivAt_apply (𝕜 := ℝ) j p)
    exact DFunLike.congr_fun du v
  have left p (hp : p ∈ U) (v : CutoffPoint) : D p v 0 = v 0 ∧ D p v 2 = v 1 :=
    ⟨proj p hp 0 0 (fun q hq => (same q hq).1) v,proj p hp 2 1 (fun q hq => (same q hq).2) v⟩
  refine ⟨b,G,M,hm,graph,variation,?_,?_⟩
  · intro p hp q hq
    apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
    intro v
    apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
    intro i
    change |D p v i-D q v i| ≤ (1/2000:ℝ)*‖v‖
    have negB j (hj : j=1 ∨ j=3) : |D p v j-D q v j| ≤ (1/2000:ℝ)*‖v‖ :=
      (abs_sub _ _).trans (by linarith only [small p hp j hj v,small q hq j hj v])
    fin_cases i
    · change |D p v 0 - D q v 0| ≤ (1/2000:ℝ)*‖v‖
      rw [(left p hp v).1,(left q hq v).1,sub_self,abs_zero]; positivity
    · exact negB 1 (Or.inl rfl)
    · change |D p v 2 - D q v 2| ≤ (1/2000:ℝ)*‖v‖
      rw [(left p hp v).2,(left q hq v).2,sub_self,abs_zero]; positivity
    · exact negB 3 (Or.inr rfl)
  · intro p hp
    refine ⟨(d p hp).1,?_⟩
    intro v
    refine ⟨le_antisymm ?_ ?_,(left p hp v).1,(left p hp v).2,
      small p hp 1 (Or.inl rfl) v,small p hp 3 (Or.inr rfl) v⟩
    · apply (pi_norm_le_iff_of_nonneg (norm_nonneg v)).mpr
      intro i
      change |D p v i| ≤ ‖v‖
      fin_cases i
      · change |D p v 0| ≤ ‖v‖
        rw [(left p hp v).1]; exact norm_le_pi_norm v 0
      · change |D p v 1| ≤ ‖v‖
        linarith only [small p hp 1 (Or.inl rfl) v,norm_nonneg v]
      · change |D p v 2| ≤ ‖v‖
        rw [(left p hp v).2]; exact norm_le_pi_norm v 1
      · change |D p v 3| ≤ ‖v‖
        linarith only [small p hp 3 (Or.inr rfl) v,norm_nonneg v]
    · apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
      intro j
      fin_cases j
      · change ‖v 0‖ ≤ ‖D p v‖
        rw [←(left p hp v).1]; exact norm_le_pi_norm _ 0
      · change ‖v 1‖ ≤ ‖D p v‖
        rw [←(left p hp v).2]; exact norm_le_pi_norm _ 2

end HopfSpec
