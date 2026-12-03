import Round2hDualState
import Round2hTaylorCheck

namespace HopfSpec.Round2hTaylor
open MovingTaylor Set
open scoped ContDiff

def dirInitialCheck (u v : Table) : Bool :=
  containedCheck (invDirZero (u.r 0) (v.x 1 0)) (v.r 0) &&
  containedCheck (expDirZero (5/2) (u.b 0) (v.r 0)) (v.b 0)

def dirStateNext (p : Parameters) (u v : Table) (h : ℚ) (n : ℕ) (i : Fin 4) :=
  boxMul (point (h/((n:ℚ)+1))) (dirRhs p u.x v.x u.b v.b n i)

def dirStepCheck (p : Parameters) (u v : Table) (h : ℚ) (n : ℕ) : Bool :=
  decide (∀ i, containedCheck (dirStateNext p u v h n i) (v.x i (n+1)) = true) &&
  containedCheck (invDirNext (u.x 1) (v.x 1) u.r v.r n) (v.r (n+1)) &&
  containedCheck (expDirNext (5/2) u.r v.r u.b v.b n) (v.b (n+1))

def dualCheck (p : Parameters) (u : Table) (v : Fin 4→Table) (h : ℚ) (m k N : ℕ) : Bool :=
  check p u h m k N && decide (∀ j, dirInitialCheck u (v j) = true ∧
    ∀ n : Fin N, dirStepCheck p u (v j) h n.val = true)

structure DirHolds (v : Table) (h t : ℝ) (y : ℝ→MovingField.Variations) (j : Fin 4) (n : ℕ) : Prop where
  x : ∀ i, encloses (v.x i n) (stateSeries h t (fun s => (y s).2 j) i n)
  r : encloses (v.r n) (inverseDirection (timeSeries h t (MovingTaylor.reciprocalCurve (fun s => (y s).1)))
    (stateSeries h t (fun s => (y s).2 j) 1) n)
  b : encloses (v.b n) (burnDirection leftParam (timeSeries h t (MovingTaylor.reciprocalCurve (fun s => (y s).1)))
    (stateSeries h t (fun s => (y s).2 j) 1) (timeSeries h t (burnCurve (fun s => (y s).1))) n)

/-- Validates all 20 physical and variational coefficient entries for any sampling
time in the closed substep. Order zero is the actual 20D state at that time. -/
theorem dualCheck_sound {p u v h m k N} (hp : Valid p) (hc : dualCheck p u v h m k N=true)
    (hh : 0<(h:ℝ)) {t : ℝ} (ht : t∈Icc 0 (h:ℝ)) {y : ℝ→MovingField.Variations}
    (xy : ∀ i, encloses (u.x i 0) ((y t).1 i))
    (dy : ∀ j i, encloses ((v j).x i 0) ((y t).2 j i))
    (ode : ∀ s∈Icc 0 (h:ℝ), HasDerivWithinAt y (MovingField.variationalField (y s)) (Icc 0 (h:ℝ)) s)
    (vol : ∀ s∈Icc 0 (h:ℝ), 0<MovingChart.volume (y s).1)
    (hot : ∀ s∈Icc 0 (h:ℝ), 0<MovingChart.gap (y s).1)
    (n : ℕ) (hn : n≤N) :
    Holds u h t (fun s=>(y s).1) n ∧ ∀ j, DirHolds (v j) h t y j n := by
  simp only [dualCheck,Bool.and_eq_true,decide_eq_true_eq] at hc
  have st : solvesOn (fun _=>baseField) (fun s=>(y s).1) 0 h := by
    intro s hs
    simpa only [MovingField.variationalField,MovingField.rhs_physical (vol s hs) (hot s hs)] using (ode s hs).fst
  have sm := MovingField.variational_solution_smooth hh ode hot
  have realState m (hm : m≤N) := check_sound hp hc.1 hh ht xy (contDiffOn_pi.mp sm.fst) st vol hot m hm
  refine ⟨realState n hn,?_⟩
  intro j
  let X := fun s => (y s).1
  let W := fun s => (y s).2 j
  let R := timeSeries h t (MovingTaylor.reciprocalCurve X)
  let B := timeSeries h t (burnCurve X)
  let D := inverseDirection R (stateSeries h t W 1)
  let V := burnDirection leftParam R (stateSeries h t W 1) B
  have ig := variational_ignition_dual hh ode hot ht j
  change D 0=(-1*R 0*R 0)*stateSeries h t W 1 0 ∧ V 0=B 0*(-leftParam*D 0) ∧
    ∀ k, D (k+1)=invDualStep (stateSeries h t X 1) (stateSeries h t W 1) R D k ∧
      V (k+1)=expDualStep leftParam R D B V k at ig
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero =>
      have ch := (hc.2 j).1
      simp only [dirInitialCheck,Bool.and_eq_true] at ch
      have init i : encloses ((v j).x i 0) (stateSeries h t W i 0) := by
        simpa [stateSeries,timeSeries,coefficient,W] using dy j i
      have d0 : encloses ((v j).r 0) (D 0) := ig.1 ▸
        containedCheck_sound ch.1 (invDirZero_sound (realState 0 hn).r (init 1))
      refine ⟨init,d0,?_⟩
      change encloses _ (V 0)
      rw [ig.2.1]
      apply containedCheck_sound ch.2
      simpa [leftParam] using (expDirZero_sound (5/2) (realState 0 hn).b d0)
    | succ n =>
      have ch := (hc.2 j).2 ⟨n,by omega⟩
      simp only [dirStepCheck,Bool.and_eq_true,decide_eq_true_eq] at ch
      have prev l (hl : l≤n) := ih l (by omega) (by omega)
      have sw i : encloses ((v j).x i (n+1)) (stateSeries h t W i (n+1)) := by
        rw [variation_recurrence hh ode hot ht n j i]
        apply containedCheck_sound (ch.1.1 i)
        simpa [dirStateNext] using boxMul_sound (point_ok (h/((n:ℚ)+1))) (dirRhs_sound hp n
          (fun k l hl=>(realState l (by omega)).x k) (fun k l hl=>(prev l hl).x k)
          (fun l hl=>(realState l (by omega)).b) (fun l hl=>(prev l hl).b) i)
      have sw1 l (hl:l≤n+1) : encloses ((v j).x 1 l) (stateSeries h t W 1 l) := by
        rcases Nat.eq_or_lt_of_le hl with eq|lt
        · simpa only [eq] using sw 1
        · exact (prev l (by omega)).x 1
      have dr : encloses ((v j).r (n+1)) (D (n+1)) := by
        rw [(ig.2.2 n).1]
        exact containedCheck_sound ch.1.2 (invDirNext_sound n
          (fun l hl => (realState l (hl.trans hn)).x 1) sw1
          (fun l hl => (realState l (by omega)).r) (fun l hl => (prev l hl).r))
      have rd l (hl:l≤n+1) : encloses ((v j).r l) (D l) := by
        rcases Nat.eq_or_lt_of_le hl with eq|lt
        · simpa only [eq] using dr
        · exact (prev l (by omega)).r
      refine ⟨sw,dr,?_⟩
      change encloses _ (V (n+1))
      rw [(ig.2.2 n).2]
      apply containedCheck_sound ch.2
      simpa only [leftParam,Rat.cast_div,Rat.cast_ofNat] using expDirNext_sound (5/2) n
        (fun l hl => (realState l (hl.trans hn)).r) rd (fun l hl => (realState l (by omega)).b)
        (fun l hl => (prev l hl).b)

#print axioms dualCheck_sound
end HopfSpec.Round2hTaylor

