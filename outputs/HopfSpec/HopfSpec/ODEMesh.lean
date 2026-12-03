import HopfSpec.ODEEnclosure

open Set Metric
namespace HopfSpec
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem deriv_on_closed {F : ℝ → E → E} {u w : ℝ → E} {a b : ℝ}
    (hu : solvesOn F u a b) (hw : EqOn w u (Icc a b)) (x : ℝ) :
    HasDerivWithinAt w (F x (w x)) (Icc a b) x := by
  by_cases hx : x ∈ Icc a b
  · rw [hw hx]
    exact (hu x hx).congr_of_mem (fun t ht => hw ht) hx
  · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [isClosed_Icc.closure_eq])

/-- Exact segments have a common endpoint state. At the joint their
one-sided derivatives agree because both solve the same equation. -/
theorem joinExactSegments {F : ℝ → E → E} {u v : ℝ → E} {a b c : ℝ}
    (hab : a ≤ b) (hbc : b ≤ c) (hu : solvesOn F u a b) (hv : solvesOn F v b c)
    (hjoin : v b = u b) : ∃ w, solvesOn F w a c ∧
      EqOn w u (Icc a b) ∧ EqOn w v (Icc b c) := by
  let w := fun x => if x ≤ b then u x else v x
  have hl : EqOn w u (Icc a b) := fun x hx => if_pos hx.2
  have hr : EqOn w v (Icc b c) := by
    intro x hx
    obtain rfl | hlt := hx.1.eq_or_lt
    · simpa only [w,if_pos le_rfl] using hjoin.symm
    · exact if_neg (not_le.mpr hlt)
  refine ⟨w,?_,hl,hr⟩
  intro x _
  rw [← Icc_union_Icc_eq_Icc hab hbc]
  exact (deriv_on_closed hu hl x).union (deriv_on_closed hv hr x)

def jointCheck (prior jump next : ℚ) : Bool := decide (0 ≤ jump ∧ prior+jump ≤ next)

omit [NormedSpace ℝ E] in
theorem jointCheck_sound {prior jump next : ℚ} {x y z : E} (hc : jointCheck prior jump next = true)
    (hx : dist x y ≤ (prior:ℝ)) (hy : dist y z ≤ (jump:ℝ)) : dist x z ≤ (next:ℝ) :=
  (dist_triangle x y z).trans ((add_le_add hx hy).trans (by exact_mod_cast (of_decide_eq_true hc).2))

/-- Existence on a finite nonuniform grid. Every step can use a different
approximate curve, Jacobian bound, residual, and radius. The same exact
solution satisfies the error estimate at all points of every step. -/
theorem certifiedMesh_exists [CompleteSpace E] {F : ℝ → E → E} (T : ℕ → ℝ)
    (p dp : ℕ → ℝ → E) (q : ℕ → StepBudget) (jump : ℕ → ℚ) {x₀ : E} (N : ℕ)
    (start : dist x₀ (p 0 (T 0)) ≤ ((q 0).entry:ℝ))
    (steps : ∀ i < N, stepCheck (q i) = true ∧ StepData F (p i) (dp i) (T i) (T (i+1)) (q i))
    (joins : ∀ i, i+1 < N → jointCheck (q i).exitRadius (jump i) (q (i+1)).entry = true ∧
      dist (p i (T (i+1))) (p (i+1) (T (i+1))) ≤ (jump i:ℝ)) :
    ∃ u, u (T 0) = x₀ ∧ solvesOn F u (T 0) (T N) ∧
      ∀ i < N, ∀ t ∈ Icc (T i) (T (i+1)), dist (u t) (p i t) ≤ ((q i).exitRadius:ℝ) := by
  induction N with
  | zero =>
    refine ⟨fun _ => x₀, rfl, ?_, by simp⟩
    intro t _
    rw [Icc_self]
    exact HasFDerivWithinAt.singleton
  | succ n ih =>
    obtain ⟨u,hu₀,hu,herr⟩ := ih (fun i hi => steps i (by omega))
      (fun i hi => joins i (by omega))
    obtain ⟨hc,hd⟩ := steps n (by omega)
    have htime (i j : ℕ) (hij : i ≤ j) (hj : j ≤ n+1) : T i ≤ T j := by
      induction j, hij using Nat.le_induction with
      | base => rfl
      | succ j hj' ih' => exact (ih' (by omega)).trans (steps j (by omega)).2.ordered
    have hentry : dist (u (T n)) (p n (T n)) ≤ ((q n).entry:ℝ) := by
      cases n with
      | zero => simpa only [hu₀] using start
      | succ k =>
        obtain ⟨hjoin,hgap⟩ := joins k (by omega)
        exact jointCheck_sound hjoin (herr k (by omega) _ ⟨(steps k (by omega)).2.ordered,le_rfl⟩) hgap
    obtain ⟨v,hv₀,hv,hverr⟩ := certifiedStep_exists hc hd hentry
    obtain ⟨w,hw,hl,hr⟩ := joinExactSegments (htime 0 n (by omega) (by omega)) hd.ordered hu hv hv₀
    refine ⟨w,(hl ⟨le_rfl,htime 0 n (by omega) (by omega)⟩).trans hu₀,hw,?_⟩
    intro i hi t ht
    obtain h | rfl := (Nat.le_of_lt_succ hi).lt_or_eq
    · rw [hl ⟨(htime 0 i (by omega) (by omega)).trans ht.1,
        ht.2.trans (htime (i+1) n (by omega) (by omega))⟩]
      exact herr i h t ht
    · rw [hr ht]
      exact hverr t ht

end HopfSpec
