import Round2abFree

noncomputable section
open Filter Set
open scoped ContDiff Topology
namespace HopfSpec.LeftFrame
theorem inverse_of_coefficients {n : WithTop ℕ∞} {b : ℝ → SaddleBlocks} {a : ℝ}
    (hA : ContDiffAt ℝ n (fun t => (b t).A) a)
    (hB : ContDiffAt ℝ n (fun t => (b t).B) a)
    (hg : ContDiffAt ℝ n (fun t => (b t).gp) a)
    (hn : ContDiffAt ℝ n (fun t => (b t).gn) a)
    (hm : ContDiffAt ℝ n (fun t => (b t).m) a)
    (hr : ContDiffAt ℝ n (fun t => (b t).rp) a)
    (hs : ContDiffAt ℝ n (fun t => (b t).rn) a) (x : ProfilePoint) :
    ContDiffAt ℝ n (fun p : ℝ × ProfilePoint => ( (b p.1).chart burntScale_pos.ne').symm p.2) (a,x) := by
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
      (((b p.1).gp-(b p.1).A)*p.2 0-(b p.1).B*p.2 1) /
      ((b p.1).B*((b p.1).gp-(b p.1).gn))) (a,x)
    apply ContDiffAt.div
    · exact (((lift hg).sub (lift hA)).mul (co 0)).sub ((lift hB).mul (co 1))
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
  · change ContDiffAt ℝ n (fun p : ℝ × ProfilePoint =>
      ((b p.1).rp*p.2 2-(b p.1).m*p.2 3) /
      (burntScale*(b p.1).m*((b p.1).rp-(b p.1).rn))) (a,x)
    apply ContDiffAt.div
    · exact ((lift hr).mul (co 2)).sub ((lift hm).mul (co 3))
    · exact (sc.mul (lift hm)).mul ((lift hr).sub (lift hs))
    · exact mul_ne_zero (mul_ne_zero burntScale_pos.ne' (b a).m_pos.ne')
        (sub_pos.mpr ((b a).rn_neg.trans (b a).rp_pos)).ne'

end HopfSpec.LeftFrame
namespace HopfSpec.ParamModes
open LeftFrame

theorem inverse_of_jacobian {b : ℝ → SaddleBlocks} {a : ℝ} (ha : 0<a)
    (eqn : ∀ᶠ t in 𝓝 a, (b t).matrix = burntJacobian t) (x : ProfilePoint) :
    ContDiffAt ℝ ∞ (fun p : ℝ × ProfilePoint => ((b p.1).chart burntScale_pos.ne').symm p.2) (a,x) := by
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
  exact inverse_of_coefficients A B gp gn m rp rn x

theorem physical_inverse_smooth {a : ℝ} (ha : 0<a) (x : ProfilePoint) :
    ContDiffAt ℝ ∞ (fun p : ℝ × ProfilePoint => ((physicalBlocks p.1).chart burntScale_pos.ne').symm p.2) (a,x) :=
  inverse_of_jacobian ha (by filter_upwards [Ioi_mem_nhds ha] with t ht using physicalBlocks_matrix ht) x
#print axioms physical_inverse_smooth
end HopfSpec.ParamModes
