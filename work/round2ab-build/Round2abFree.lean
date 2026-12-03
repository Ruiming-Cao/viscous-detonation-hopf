import Round2aaGraph
import Round2abModes
import Round2abFamily
import Mathlib.Analysis.Calculus.ContDiff.RCLike

noncomputable section
open Filter Set
open scoped ContDiff Topology
namespace HopfSpec.LeftFrame

/-- Joint regularity of the inverse chart's two free components, at any order. -/
theorem free_of_coefficients {n : WithTop ℕ∞} {b : ℝ → SaddleBlocks} {a : ℝ}
    (hA : ContDiffAt ℝ n (fun t => (b t).A) a)
    (hB : ContDiffAt ℝ n (fun t => (b t).B) a)
    (hg : ContDiffAt ℝ n (fun t => (b t).gp) a)
    (hn : ContDiffAt ℝ n (fun t => (b t).gn) a)
    (hm : ContDiffAt ℝ n (fun t => (b t).m) a)
    (hr : ContDiffAt ℝ n (fun t => (b t).rp) a)
    (hs : ContDiffAt ℝ n (fun t => (b t).rn) a) (x : ProfilePoint) :
    ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => free (b p.1) p.2) (a,x) := by
  have co (j : Fin 4) : ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => p.2 j) (a,x) :=
    ((ContinuousLinearMap.proj j : ProfilePoint →L[ℝ] ℝ).comp (ContinuousLinearMap.snd ℝ ℝ ProfilePoint)).contDiff.contDiffAt
  have lift {f : ℝ → ℝ} (hf : ContDiffAt ℝ n f a) :
      ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => f p.1) (a,x) := hf.comp (a,x) contDiffAt_fst
  have sc : ContDiffAt ℝ n (fun _ : ℝ × ProfilePoint => burntScale) (a,x) := contDiffAt_const
  apply contDiffAt_pi.mpr
  intro i
  fin_cases i
  · change ContDiffAt ℝ n (fun p : ℝ × ProfilePoint =>
      ((b p.1).B*p.2 1-((b p.1).gn-(b p.1).A)*p.2 0) /
      ((b p.1).B*((b p.1).gp-(b p.1).gn))) (a,x)
    apply ContDiffAt.div
    · exact ((lift hB).mul (co 1)).sub (((lift hn).sub (lift hA)).mul (co 0))
    · exact (lift hB).mul ((lift hg).sub (lift hn))
    · exact mul_ne_zero (b a).B_ne (sub_pos.mpr ((b a).gn_neg.trans (b a).gp_pos)).ne'
  · change ContDiffAt ℝ n (fun p : ℝ × ProfilePoint =>
      ((b p.1).m*p.2 3-(b p.1).rn*p.2 2) /
      (burntScale*(b p.1).m*((b p.1).rp-(b p.1).rn))) (a,x)
    apply ContDiffAt.div
    · exact ((lift hm).mul (co 3)).sub ((lift hs).mul (co 2))
    · exact (sc.mul (lift hm)).mul ((lift hr).sub (lift hs))
    · exact mul_ne_zero (mul_ne_zero burntScale_pos.ne' (b a).m_pos.ne')
        (sub_pos.mpr ((b a).rn_neg.trans (b a).rp_pos)).ne'

theorem chart_of_coefficients {n : WithTop ℕ∞} {b : ℝ → SaddleBlocks} {a : ℝ}
    (hA : ContDiffAt ℝ n (fun t => (b t).A) a)
    (hB : ContDiffAt ℝ n (fun t => (b t).B) a)
    (hg : ContDiffAt ℝ n (fun t => (b t).gp) a)
    (hn : ContDiffAt ℝ n (fun t => (b t).gn) a)
    (hm : ContDiffAt ℝ n (fun t => (b t).m) a)
    (hr : ContDiffAt ℝ n (fun t => (b t).rp) a)
    (hs : ContDiffAt ℝ n (fun t => (b t).rn) a) (x : ProfilePoint) :
    ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => (b p.1).chart burntScale_pos.ne' p.2) (a,x) := by
  have co (j : Fin 4) : ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => p.2 j) (a,x) :=
    ((ContinuousLinearMap.proj j : ProfilePoint →L[ℝ] ℝ).comp (ContinuousLinearMap.snd ℝ ℝ ProfilePoint)).contDiff.contDiffAt
  have lift {f : ℝ → ℝ} (hf : ContDiffAt ℝ n f a) :
      ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => f p.1) (a,x) := hf.comp (a,x) contDiffAt_fst
  have sc : ContDiffAt ℝ n (fun _ : ℝ × ProfilePoint => burntScale) (a,x) := contDiffAt_const
  apply contDiffAt_pi.mpr
  intro i
  fin_cases i
  · exact (lift hB).mul ((co 0).add (co 1))
  · exact ((((lift hg).sub (lift hA)).mul (co 0))).add (((lift hn).sub (lift hA)).mul (co 1))
  · exact (sc.mul (lift hm)).mul ((co 2).add (co 3))
  · exact sc.mul (((lift hr).mul (co 2)).add ((lift hs).mul (co 3)))

open ParamModes

/-- Any choice of blocks realizing the true Jacobian near a positive parameter has the
same locally constant gas entries and the same two smooth species roots. -/
theorem charts_of_jacobian {b : ℝ → SaddleBlocks} {a : ℝ} (ha : 0<a)
    (eqn : ∀ᶠ t in 𝓝 a, (b t).matrix = burntJacobian t) (x : ProfilePoint) :
    ContDiffAt ℝ ∞ (fun p : ℝ × ProfilePoint => free (b p.1) p.2) (a,x) ∧
    ContDiffAt ℝ ∞ (fun p : ℝ × ProfilePoint => (b p.1).chart burntScale_pos.ne' p.2) (a,x) := by
  have base := eqn.self_of_nhds
  have C (f : SaddleBlocks → ℝ) (same : ∀ᶠ t in 𝓝 a, f (b t) = f (b a)) :
      ContDiffAt ℝ ∞ (fun t => f (b t)) a :=
    (contDiffAt_const (c := f (b a))).congr_of_eventuallyEq same
  have A := C SaddleBlocks.A (eqn.mono fun _ h => (entries_eq h base).1)
  have B := C SaddleBlocks.B (eqn.mono fun _ h => (entries_eq h base).2.1)
  have m := C SaddleBlocks.m (eqn.mono fun _ h => (entries_eq h base).2.2.2.2.2.1)
  have gp := C SaddleBlocks.gp (eqn.mono fun _ h => (entries_eq h base).2.2.2.2.2.2.1)
  have gn := C SaddleBlocks.gn (eqn.mono fun _ h => (entries_eq h base).2.2.2.2.2.2.2)
  have rp : ContDiffAt ℝ ∞ (fun t => (b t).rp) a :=
    (roots_smooth ha.le).1.congr_of_eventuallyEq (eqn.mono fun _ h => (roots_eq h).1)
  have rn : ContDiffAt ℝ ∞ (fun t => (b t).rn) a :=
    (roots_smooth ha.le).2.congr_of_eventuallyEq (eqn.mono fun _ h => (roots_eq h).2)
  exact ⟨free_of_coefficients A B gp gn m rp rn x, chart_of_coefficients A B gp gn m rp rn x⟩

theorem physical_charts_smooth {a : ℝ} (ha : 0<a) (x : ProfilePoint) :
    ContDiffAt ℝ ∞ (fun p : ℝ × ProfilePoint => free (physicalBlocks p.1) p.2) (a,x) ∧
    ContDiffAt ℝ ∞ (fun p : ℝ × ProfilePoint => (physicalBlocks p.1).chart burntScale_pos.ne' p.2) (a,x) :=
  charts_of_jacobian ha (by filter_upwards [Ioi_mem_nhds ha] with t ht using physicalBlocks_matrix ht) x

theorem physical_free_strict {a : ℝ} (ha : 0<a) (x : ProfilePoint) :
    HasStrictFDerivAt (fun p : ℝ × ProfilePoint => free (physicalBlocks p.1) p.2)
      (fderiv ℝ (fun p : ℝ × ProfilePoint => free (physicalBlocks p.1) p.2) (a,x)) (a,x) :=
  (physical_charts_smooth ha x).1.hasStrictFDerivAt (by simp)

theorem physical_chart_strict {a : ℝ} (ha : 0<a) (x : ProfilePoint) :
    HasStrictFDerivAt (fun p : ℝ × ProfilePoint => (physicalBlocks p.1).chart burntScale_pos.ne' p.2)
      (fderiv ℝ (fun p : ℝ × ProfilePoint => (physicalBlocks p.1).chart burntScale_pos.ne' p.2) (a,x))
      (a,x) :=
  (physical_charts_smooth ha x).2.hasStrictFDerivAt (by simp)

#print axioms charts_of_jacobian
#print axioms physical_charts_smooth
#print axioms physical_free_strict
#print axioms physical_chart_strict
#print axioms chart_of_coefficients
#print axioms free_of_coefficients
end HopfSpec.LeftFrame

