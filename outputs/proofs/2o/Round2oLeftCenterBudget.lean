import Round2oSharpLeft
import Round2oLeftGains

noncomputable section
namespace HopfSpec.LeftFrame
open FrozenMatching MixedReport

/-- The weighted absolute contribution of both left rows. -/
def leftWeighted (q : Fin 2708) (v : CutoffPoint) : ℝ :=
  (|(entry q 0 : ℝ)*v 0| + |(entry q 1 : ℝ)*v 1|) / (rowWeight q : ℝ)

private theorem two_rows {v : CutoffPoint} (q : Fin 2708) {a b : ℝ}
    (va : |v 0| ≤ a) (vb : |v 1| ≤ b) :
    leftWeighted q v ≤ 28*10^34*a + 2*10^35*b := by
  have w : 0 < (rowWeight q:ℝ) := by exact_mod_cast rowWeight_pos q
  have g := left_gains q
  have h0 := mul_le_mul g.1 va (abs_nonneg _) (by positivity)
  have h1 := mul_le_mul g.2 vb (abs_nonneg _) (by positivity)
  unfold leftWeighted
  rw [div_le_iff₀ w,abs_mul,abs_mul]
  linarith only [h0,h1]

/-- Uniform bound on the graph correction over the entire enlarged label set. -/
theorem left_trace_weighted {b X} (fr : Frame b X) {p : CutoffPoint}
    (hp : p∈enlargedLabels b) (q : Fin 2708) :
    leftWeighted q (frozenLeft (trace b X p)) ≤ 706/10^7 := by
  refine (two_rows q (frozen_trace_cap fr hp 0) (frozen_trace_cap fr hp 1)).trans ?_
  norm_num [traceRowCap]

/-- Actual left residual at the frozen Newton center, including both its
linear archived row and its nonlinear half-line trace. -/
theorem left_center_weighted {b X} (fr : Frame b X) (q : Fin 2708) :
    leftWeighted q (graphRows b X frozenLeft (nodes 0 0)) ≤ 70601/10^9 := by
  let x := nodes 0 0
  have bd (i : Fin 2) : |graphRows b X frozenLeft x i| ≤
      |frozenLeft x i|+(traceRowCap i:ℝ) := by
    change |frozenLeft (x-trace b X (free b x)) i| ≤ _
    rw [map_sub]; exact (abs_sub _ _).trans (add_le_add_left (frozen_center_trace_cap fr i) _)
  have c := frozenLeft_center
  have a := (bd 0).trans (add_le_add_right c.1 _)
  have d := (bd 1).trans (add_le_add_right c.2 _)
  refine (two_rows q a d).trans ?_
  norm_num [traceRowCap]

#print axioms left_trace_weighted
#print axioms left_center_weighted
end HopfSpec.LeftFrame
