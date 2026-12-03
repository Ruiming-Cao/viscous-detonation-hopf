import QuadraticMovingField
import QuadraticTaylorIgnition

noncomputable section
open Set Finset
open scoped ContDiff
namespace HopfSpec.MovingTaylor

abbrev Sequence := ℕ → ℝ
def convolution (x y : Sequence) (n : ℕ) := ∑ k ∈ range (n+1), x k*y (n-k)
def timeSeries (h t : ℝ) (y : ℝ → ℝ) : Sequence := fun n => coefficient y h n t
def stateSeries (h t : ℝ) (y : ℝ → ProfilePoint) (i : Fin 4) := timeSeries h t (fun s=>y s i)
def constantGap := zndTemperature 0-ignitionTemp
def burnCurve (y : ℝ→ProfilePoint) :=
  exponentialFactor leftParam (reciprocalGap constantGap (fun s=>y s 1))

/-- Coefficient of the four physical right-hand sides before integration in time. -/
def rhsSeries (x : Fin 4 → Sequence) (b : Sequence) (n : ℕ) : ProfilePoint :=
  let V := zndVolume 0
  let sq := convolution (x 0) (x 0)
  let v2 := fun m => sq m+(2*V)*x 0 m+(if m=0 then V^2 else 0)
  let en := fun m => MovingField.eg*x 0 m-x 1 m-heat*(x 2 m+x 3 m)+(1/2)*sq m
  let dz := 20*convolution v2 (x 3) n
  ![MovingField.a00*x 0 n-4*x 1 n-20*sq n,
    MovingField.a10*x 0 n-(20*V)*(x 1 n+heat*(x 2 n+x 3 n))+20*convolution (x 0) en n,
    dz,rate leftParam*convolution b (x 2) n-dz]

private structure At (h t : ℝ) (f : ℝ→ℝ) (x : Sequence) : Prop where
  smooth : ContDiffOn ℝ ∞ f (Icc 0 h)
  eqn : ∀ n, coefficient f h n t = x n

private theorem At.add {h t f g x y} (p : At h t f x) (q : At h t g y)
    (hh : 0<h) (ht : t∈Icc 0 h) :
    At h t (fun s=>f s+g s) (fun n=>x n+y n) := by
  refine ⟨p.smooth.add q.smooth,fun n=>?_⟩
  rw [←p.eqn n,←q.eqn n]
  unfold coefficient
  change iteratedDerivWithin n (f+g) _ t * _ / _ = _
  rw [iteratedDerivWithin_add ht (uniqueDiffOn_Icc hh)
    ((p.smooth t ht).of_le (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)).le)
    ((q.smooth t ht).of_le (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)).le)]
  ring

private theorem At.sub {h t f g x y} (p : At h t f x) (q : At h t g y)
    (hh : 0<h) (ht : t∈Icc 0 h) :
    At h t (fun s=>f s-g s) (fun n=>x n-y n) := by
  refine ⟨p.smooth.sub q.smooth,fun n=>?_⟩
  rw [←p.eqn n,←q.eqn n]
  unfold coefficient
  change iteratedDerivWithin n (f-g) _ t * _ / _ = _
  rw [iteratedDerivWithin_sub ht (uniqueDiffOn_Icc hh)
    ((p.smooth t ht).of_le (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)).le)
    ((q.smooth t ht).of_le (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)).le)]
  ring

private theorem At.scale {h t f x} (p : At h t f x) (c : ℝ)
    (hh : 0<h) (ht : t∈Icc 0 h) :
    At h t (fun s=>c*f s) (fun n=>c*x n) := by
  refine ⟨contDiffOn_const.mul p.smooth,fun n=>?_⟩
  rw [←p.eqn n]
  unfold coefficient
  rw [iteratedDerivWithin_const_mul ht (uniqueDiffOn_Icc hh) c
    ((p.smooth t ht).of_le (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)).le)]
  ring

private theorem At.mul {h t f g x y} (p : At h t f x) (q : At h t g y)
    (hh : 0<h) (ht : t∈Icc 0 h) : At h t (fun s=>f s*g s) (convolution x y) := by
  refine ⟨p.smooth.mul q.smooth,fun n=>?_⟩
  rw [product_coefficient hh p.smooth q.smooth n ht]
  simp only [p.eqn,q.eqn,convolution]

private theorem constantSeries (h t c : ℝ) :
    At h t (fun _=>c) (fun n=>if n=0 then c else 0) := by
  refine ⟨contDiffOn_const,fun n=>?_⟩
  cases n with
  | zero => simp [coefficient]
  | succ n =>
    have eqn : ∀ k, iteratedDerivWithin (k+1) (fun _ : ℝ=>c) (Icc 0 h) = fun _=>0 := by
      intro k; induction k with
      | zero => funext s; rw [iteratedDerivWithin_succ,iteratedDerivWithin_zero]; simp
      | succ k ih => funext s; rw [iteratedDerivWithin_succ,ih]; simp
    simp [coefficient,eqn]

private def assembled (x : ProfilePoint) :=
  let V := zndVolume 0
  let sq := x 0*x 0
  let v2 := sq+(2*V)*x 0+V^2
  let en := MovingField.eg*x 0-x 1-heat*(x 2+x 3)+(1/2)*sq
  let dz := 20*(v2*x 3)
  let b := Real.exp (-leftParam*(constantGap+x 1)⁻¹)
  ![MovingField.a00*x 0-4*x 1-20*sq,
    MovingField.a10*x 0-(20*V)*(x 1+heat*(x 2+x 3))+20*(x 0*en),
    dz,rate leftParam*(b*x 2)-dz]

private theorem assembled_eq (x : ProfilePoint) : assembled x=MovingField.rhs x := by
  have gap : constantGap+x 1=MovingChart.gap x := by unfold constantGap MovingChart.gap; ring
  ext i
  fin_cases i <;> simp [assembled,MovingField.rhs,MovingField.energy,MovingField.burn,gap] <;> ring

/-- One equality for every state component, order, and evaluation time in a closed hot step. -/
theorem state_recurrence {h : ℝ} (hh : 0<h) {y : ℝ→ProfilePoint}
    (smooth : ∀ i : Fin 4, ContDiffOn ℝ ∞ (fun s=>y s i) (Icc 0 h))
    (ode : solvesOn (fun _=>baseField) y 0 h)
    (vol : ∀ s∈Icc 0 h, 0<MovingChart.volume (y s))
    (hot : ∀ s∈Icc 0 h, 0<MovingChart.gap (y s))
    {t : ℝ} (ht : t∈Icc 0 h) (n : ℕ) (i : Fin 4) :
    stateSeries h t y i (n+1) =
      h/(n+1:ℝ) * rhsSeries (stateSeries h t y) (timeSeries h t (burnCurve y)) n i := by
  let p := stateSeries h t y
  let b := timeSeries h t (burnCurve y)
  have X j : At h t (fun s=>y s j) (p j) := ⟨smooth j,fun _=>rfl⟩
  have gap s (hs : s∈Icc 0 h) : 0<constantGap+y s 1 := by
    have a := hot s hs
    unfold MovingChart.gap at a; unfold constantGap; linarith only [a]
  have gs : ContDiffOn ℝ ∞ (fun s=>constantGap+y s 1) (Icc 0 h) := contDiffOn_const.add (smooth 1)
  have bs : At h t (burnCurve y) b :=
    ⟨(contDiffOn_const.mul (gs.inv (fun s hs=>(gap s hs).ne'))).exp,fun _=>rfl⟩
  have sq := (X 0).mul (X 0) hh ht
  have v2 := (sq.add ((X 0).scale (2*zndVolume 0) hh ht) hh ht).add
    (constantSeries h t ((zndVolume 0)^2)) hh ht
  have heatS := ((X 2).add (X 3) hh ht).scale heat hh ht
  have en := ((((X 0).scale MovingField.eg hh ht).sub (X 1) hh ht).sub heatS hh ht).add
    (sq.scale (1/2) hh ht) hh ht
  have dz := (v2.mul (X 3) hh ht).scale 20 hh ht
  have row (j : Fin 4) : At h t (fun s=>assembled (y s) j) (fun k=>rhsSeries p b k j) := by
    fin_cases j
    · exact (((X 0).scale MovingField.a00 hh ht).sub ((X 1).scale 4 hh ht) hh ht).sub (sq.scale 20 hh ht) hh ht
    · exact (((X 0).scale MovingField.a10 hh ht).sub (((X 1).add heatS hh ht).scale (20*zndVolume 0) hh ht) hh ht).add
        (((X 0).mul en hh ht).scale 20 hh ht) hh ht
    · exact dz
    · exact (((bs.mul (X 2) hh ht).scale (rate leftParam) hh ht).sub dz hh ht)
  have dy s (hs:s∈Icc 0 h) : HasDerivWithinAt (fun z=>y z i) (assembled (y s) i) (Icc 0 h) s := by
    rw [assembled_eq,MovingField.rhs_physical (vol s hs) (hot s hs)]
    exact hasDerivWithinAt_pi.mp (ode s hs) i
  exact (coefficient_of_ode hh dy n ht).trans (congrArg (fun z=>h/(n+1:ℝ)*z) ((row i).eqn n))

#print axioms state_recurrence
end HopfSpec.MovingTaylor
