import HopfSpec.BurntUniformTail
import Mathlib.Analysis.Calculus.Rademacher

noncomputable section
open Set Filter MeasureTheory Metric
open scoped Topology NNReal
namespace HopfSpec

/-- The graph trace in the four modal coordinates. Rademacher's theorem,
via Sébastien Gouëzel's mathlib formalization, supplies genuine Fréchet
derivatives almost everywhere. The two prescribed coordinates give a left
inverse of the derivative throughout its interior differentiability set. -/
theorem burnt_trace_derivative_ae {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ (b : SaddleBlocks) (G : (Fin 2 → ℝ) → ProfilePoint), b.matrix = burntJacobian a ∧
      (∀ p, 2*‖p‖ ≤ burntRadius →
        (∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
          burntCoords (b.chart burntScale_pos.ne') w 0 = G p) ∧
        G p 0=p 0 ∧ G p 2=p 1) ∧
      ∀ᵐ p ∂volume, 2*‖p‖ < burntRadius →
        ∃ D : (Fin 2 → ℝ) →L[ℝ] ProfilePoint, HasFDerivAt G D p ∧ ‖D‖ ≤ 2 ∧
          ∀ v, D v 0=v 0 ∧ D v 2=v 1 := by
  classical
  obtain ⟨b,W,hm,hp,hl,_,_⟩ := burnt_uniform_cutoff ha
  let S := {p : Fin 2 → ℝ | 2*‖p‖ ≤ burntRadius}
  let G (p : Fin 2 → ℝ) : ProfilePoint := if h : p ∈ S then
    burntCoords (b.chart burntScale_pos.ne') (W ⟨p,h⟩) 0 else 0
  have eq p (h : p ∈ S) : G p = burntCoords (b.chart burntScale_pos.ne') (W ⟨p,h⟩) 0 := dif_pos h
  have lip : LipschitzOnWith 2 G S := by
    apply LipschitzOnWith.of_dist_le_mul
    intro p h q k
    rw [eq p h,eq q k]
    exact (hl 0 le_rfl).dist_le_mul ⟨p,h⟩ ⟨q,k⟩
  have left p (h : p ∈ S) : G p 0=p 0 ∧ G p 2=p 1 := by
    rw [eq p h]
    exact ⟨(hp ⟨p,h⟩).1,(hp ⟨p,h⟩).2.1⟩
  refine ⟨b,G,hm,fun p h => ⟨⟨W ⟨p,h⟩,(hp ⟨p,h⟩).2.2,(eq p h).symm⟩,left p h⟩,?_⟩
  filter_upwards [lip.ae_differentiableWithinAt_of_mem (μ := volume)] with p hd
  intro h
  have nhd : S ∈ 𝓝 p := by
    have c : Continuous (fun p : Fin 2 → ℝ => 2*‖p‖) := continuous_const.mul continuous_norm
    have hb : {q : Fin 2 → ℝ | 2*‖q‖ < burntRadius} ∈ 𝓝 p :=
      (isOpen_lt c continuous_const).mem_nhds h
    exact Filter.mem_of_superset hb (fun q (hq : 2*‖q‖ < burntRadius) => hq.le)
  have hder := ((hd (mem_of_mem_nhds nhd)).differentiableAt nhd).hasFDerivAt
  refine ⟨fderiv ℝ G p,hder,norm_fderiv_le_of_lipschitzOn ℝ nhd lip,?_⟩
  have projEq (i : Fin 4) (j : Fin 2) (same : ∀ q ∈ S, G q i=q j) (v : Fin 2 → ℝ) :
      fderiv ℝ G p v i = v j := by
    have near : (fun q : Fin 2 → ℝ => q j) =ᶠ[𝓝 p] (fun q => G q i) := by
      filter_upwards [nhd] with q hq using (same q hq).symm
    have du := ((hasFDerivAt_pi'.mp hder i).congr_of_eventuallyEq near).unique
      (hasFDerivAt_apply (𝕜 := ℝ) j p)
    exact DFunLike.congr_fun du v
  intro v
  exact ⟨projEq 0 0 (fun q hq => (left q hq).1) v,projEq 2 1 (fun q hq => (left q hq).2) v⟩

end HopfSpec
