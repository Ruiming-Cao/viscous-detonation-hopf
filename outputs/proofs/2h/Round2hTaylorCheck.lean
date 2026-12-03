import Round2hTaylorBox

namespace HopfSpec.Round2hTaylor
open MovingTaylor Set
open scoped ContDiff

structure Table where
  x : Fin 4 → Series
  r : Series
  b : Series

def initialCheck (p : Parameters) (u : Table) (m k : ℕ) : Bool :=
  let g := boxAdd p.gap (u.x 1 0)
  decide (0 < g.fst) && reciprocalCheck g (u.r 0) &&
    expCheck (boxMul (point (-(5/2))) (u.r 0)) (u.b 0) m k

def stateNext (p : Parameters) (u : Table) (h : ℚ) (n : ℕ) (i : Fin 4) :=
  boxMul (point (h/((n:ℚ)+1))) (rhsBox p u.x u.b n i)

def stepCheck (p : Parameters) (u : Table) (h : ℚ) (n : ℕ) : Bool :=
  decide (∀ i, containedCheck (stateNext p u h n i) (u.x i (n+1)) = true) &&
  containedCheck (recipNext (u.x 1) u.r n) (u.r (n+1)) &&
  containedCheck (expNext u.r u.b n) (u.b (n+1))

def check (p : Parameters) (u : Table) (h : ℚ) (m k N : ℕ) : Bool :=
  initialCheck p u m k && decide (∀ n : Fin N, stepCheck p u h n.val = true)

noncomputable def reciprocalCurve (y : ℝ → ProfilePoint) := reciprocalGap constantGap (fun s=>y s 1)

structure Holds (u : Table) (h t : ℝ) (y : ℝ → ProfilePoint) (n : ℕ) : Prop where
  x : ∀ i,encloses (u.x i n) (stateSeries h t y i n)
  r : encloses (u.r n) (timeSeries h t (reciprocalCurve y) n)
  b : encloses (u.b n) (timeSeries h t (burnCurve y) n)

private theorem first {p u m k} (hp : Valid p) (hc : initialCheck p u m k = true)
    {h t : ℝ} {y : ℝ → ProfilePoint} (hy : ∀ i,encloses (u.x i 0) (y t i)) : Holds u h t y 0 := by
  simp only [initialCheck,Bool.and_eq_true] at hc
  have hr := reciprocalCheck_sound hc.1.2 (boxAdd_sound hp.gap (hy 1))
  have he := expCheck_sound hc.2 (boxMul_sound (point_ok (-(5/2))) hr)
  constructor
  · intro i; simpa [stateSeries,timeSeries,coefficient] using hy i
  · simpa [timeSeries,coefficient,reciprocalCurve,reciprocalGap] using hr
  · simpa [timeSeries,coefficient,burnCurve,exponentialFactor,reciprocalGap,leftParam] using he

private theorem advance {p u} (hp : Valid p) {h : ℚ} {t : ℝ} {y : ℝ → ProfilePoint}
    (hh : 0<(h:ℝ)) (ht : t∈Icc 0 (h:ℝ))
    (smooth : ∀ i : Fin 4, ContDiffOn ℝ ∞ (fun s=>y s i) (Icc 0 (h:ℝ)))
    (ode : solvesOn (fun _=>baseField) y 0 (h:ℝ))
    (vol : ∀ s∈Icc 0 (h:ℝ),0<MovingChart.volume (y s))
    (hot : ∀ s∈Icc 0 (h:ℝ),0<MovingChart.gap (y s))
    (n : ℕ) (prev : ∀ j≤n,Holds u h t y j) (hc : stepCheck p u h n = true) : Holds u h t y (n+1) := by
  simp only [stepCheck,Bool.and_eq_true,decide_eq_true_eq] at hc
  have xnew i : encloses (u.x i (n+1)) (stateSeries h t y i (n+1)) := by
    rw [state_recurrence hh smooth ode vol hot ht]
    apply containedCheck_sound (hc.1.1 i)
    simpa [stateNext] using boxMul_sound (point_ok (h/((n:ℚ)+1))) (rhsBox_ok hp n
      (fun i j hj=>(prev j hj).x i) (fun j hj=>(prev j hj).b) i)
  have gap s (hs : s∈Icc 0 (h:ℝ)) : 0<constantGap + y s 1 := by
    have H := hot s hs
    unfold MovingChart.gap at H; unfold constantGap; linarith only [H]
  have xat (j : ℕ) (hj:j≤n+1) : encloses (u.x 1 j) (stateSeries h t y 1 j) := by
    rcases Nat.eq_or_lt_of_le hj with he|hlt
    · simpa only [he] using xnew 1
    · exact (prev j (by omega)).x 1
  have rnew : encloses (u.r (n+1)) (timeSeries h t (reciprocalCurve y) (n+1)) := by
    change encloses _ (coefficient (reciprocalGap constantGap (fun s=>y s 1)) _ _ _)
    rw [reciprocal_coefficient hh (smooth 1) gap n ht]
    apply containedCheck_sound hc.1.2
    apply boxMul_sound (boxNeg_sound (prev 0 (Nat.zero_le _)).r)
    exact sums_ok _ fun j hj=>boxMul_sound (xat (j+1) (by omega)) (prev (n-j) (Nat.sub_le _ _)).r
  have rat (j : ℕ) (hj:j≤n+1) : encloses (u.r j) (timeSeries h t (reciprocalCurve y) j) := by
    rcases Nat.eq_or_lt_of_le hj with he|hlt
    · simpa only [he] using rnew
    · exact (prev j (by omega)).r
  refine ⟨xnew,rnew,?_⟩
  change encloses _ (coefficient (exponentialFactor leftParam (reciprocalGap constantGap (fun s=>y s 1))) _ _ _)
  rw [ignition_coefficient leftParam constantGap hh (smooth 1) gap n ht]
  apply containedCheck_sound hc.2
  apply boxMul_sound (show encloses (point (-(5/2)/((n:ℚ)+1))) (-leftParam/((n:ℝ)+1)) by
    simpa [leftParam] using point_ok (-(5/2)/((n:ℚ)+1)))
  apply sums_ok
  intro j hj
  apply boxMul_sound _ (prev (n-j) (Nat.sub_le _ _)).b
  apply boxMul_sound _ (rat (j+1) (by omega))
  simpa using point_ok ((j:ℚ)+1)

/-- Uniform at any chosen time in the hot step, including both closed endpoints. -/
theorem check_sound {p u h m k N} (hp : Valid p) (hc : check p u h m k N = true)
    (hh : 0<(h:ℝ)) {t : ℝ} (ht : t∈Icc 0 (h:ℝ)) {y : ℝ → ProfilePoint}
    (hy : ∀ i,encloses (u.x i 0) (y t i))
    (smooth : ∀ i : Fin 4, ContDiffOn ℝ ∞ (fun s=>y s i) (Icc 0 (h:ℝ)))
    (ode : solvesOn (fun _=>baseField) y 0 (h:ℝ))
    (vol : ∀ s∈Icc 0 (h:ℝ),0<MovingChart.volume (y s))
    (hot : ∀ s∈Icc 0 (h:ℝ),0<MovingChart.gap (y s)) (j : ℕ) (hj : j≤N) : Holds u h t y j := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at hc
  induction j using Nat.strong_induction_on with
  | h j ih =>
    cases j with
    | zero => exact first hp hc.1 hy
    | succ n =>
      exact advance hp hh ht smooth ode vol hot n (fun l hl=>ih l (by omega) (by omega))
        (hc.2 ⟨n,by omega⟩)

#print axioms check_sound
end HopfSpec.Round2hTaylor
