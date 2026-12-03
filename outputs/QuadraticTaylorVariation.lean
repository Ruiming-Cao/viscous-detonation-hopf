import QuadraticTaylorState
import QuadraticTaylorSmooth

noncomputable section
open Set
open scoped ContDiff
namespace HopfSpec.MovingTaylor

open private At At.mk At.eqn At.add At.sub At.scale At.mul constantSeries from QuadraticTaylorState

/-- Operations shared by real values, time series, and first-order dual numbers. -/
private structure Ops (A : Type) where
  add : A → A → A
  sub : A → A → A
  mul : A → A → A
  scale : ℝ → A → A
  const : ℝ → A

private def dual {A : Type} (op : Ops A) : Ops (A × A) where
  add x y := (op.add x.1 y.1,op.add x.2 y.2)
  sub x y := (op.sub x.1 y.1,op.sub x.2 y.2)
  mul x y := (op.mul x.1 y.1,op.add (op.mul x.2 y.1) (op.mul x.1 y.2))
  scale c x := (op.scale c x.1,op.scale c x.2)
  const c := (op.const c,op.const 0)

private def scalarOps : Ops ℝ := ⟨(·+·),(·-·),(·*·),(·*·),id⟩
private def seriesOps : Ops Sequence where
  add x y n := x n+y n
  sub x y n := x n-y n
  mul := convolution
  scale c x n := c*x n
  const c n := if n=0 then c else 0

/-- Evaluate the physical formula including the derivative of its Arrhenius factor.
    The inverse and exponential directions are -r*r*de and b*(-a)*dr. -/
private def evaluate {A : Type} (w : Ops A) (x dx : Fin 4 → A) (r b : A) (i : Fin 4) : A :=
  let op := dual w
  let u := (x 0,dx 0)
  let e := (x 1,dx 1)
  let z := (x 2,dx 2)
  let j := (x 3,dx 3)
  let dr := w.scale (-1) (w.mul (w.mul r r) (dx 1))
  let burn := (b, w.mul b (w.scale (-leftParam) dr))
  let sq := op.mul u u
  let v2 := op.add (op.add sq (op.scale (2*zndVolume 0) u)) (op.const ((zndVolume 0)^2))
  let qz := op.scale heat (op.add z j)
  let en := op.add (op.sub (op.sub (op.scale MovingField.eg u) e) qz) (op.scale (1/2) sq)
  let dz := op.scale 20 (op.mul v2 j)
  let vals := ![
    op.sub (op.sub (op.scale MovingField.a00 u) (op.scale 4 e)) (op.scale 20 sq),
    op.add (op.sub (op.scale MovingField.a10 u) (op.scale (20*zndVolume 0) (op.add e qz)))
      (op.scale 20 (op.mul u en)),dz,op.sub (op.scale (rate leftParam) (op.mul burn z)) dz]
  (vals i).2

def reciprocalCurve (y : ℝ→ProfilePoint) := reciprocalGap constantGap (fun s=>y s 1)

/-- Apply the two terms in the dual-number product rule using time convolutions. -/
def tangentSeries (x dx : Fin 4 → Sequence) (r b : Sequence) (n : ℕ) (i : Fin 4) : ℝ :=
  evaluate seriesOps x dx r b i n

private theorem eval_tangent (x v : ProfilePoint) (i : Fin 4) :
    evaluate scalarOps x v (MovingChart.gap x)⁻¹ (MovingField.burn x) i = MovingField.tangent x v i := by
  fin_cases i <;> simp [evaluate,scalarOps,dual,MovingField.tangent,MovingField.energy,div_eq_mul_inv,
    mul_inv_rev,pow_succ] <;> ring_nf
  all_goals simp

private structure Realized (h t : ℝ) where
  curve : ℝ→ℝ
  seq : Sequence
  cert : At h t curve seq

private def realizedOps {h t : ℝ} (hh : 0<h) (ht : t∈Icc 0 h) : Ops (Realized h t) where
  add x y := ⟨_,_,x.cert.add y.cert hh ht⟩
  sub x y := ⟨_,_,x.cert.sub y.cert hh ht⟩
  mul x y := ⟨_,_,x.cert.mul y.cert hh ht⟩
  scale c x := ⟨_,_,x.cert.scale c hh ht⟩
  const c := ⟨_,_,constantSeries h t c⟩

/-- Each column of any hot solution of the full state/variational ODE satisfies
    the exact full-order tangent recurrence, including both substep endpoints. -/
theorem variation_recurrence {h : ℝ} (hh : 0<h) {y : ℝ→MovingField.Variations}
    (ode : ∀ s∈Icc 0 h, HasDerivWithinAt y (MovingField.variationalField (y s)) (Icc 0 h) s)
    (hot : ∀ s∈Icc 0 h, 0<MovingChart.gap (y s).1)
    {t : ℝ} (ht : t∈Icc 0 h) (n : ℕ) (column i : Fin 4) :
    let x := fun s=> (y s).1
    let d := fun s=> (y s).2 column
    stateSeries h t d i (n+1) = h/(n+1:ℝ) * tangentSeries (stateSeries h t x)
      (stateSeries h t d) (timeSeries h t (reciprocalCurve x)) (timeSeries h t (burnCurve x)) n i := by
  let x := fun s=> (y s).1
  let d := fun s=> (y s).2 column
  have sm := MovingField.variational_solution_smooth hh ode hot
  have xs j : ContDiffOn ℝ ∞ (fun s=>x s j) (Icc 0 h) := contDiffOn_pi.mp sm.fst j
  have ds j : ContDiffOn ℝ ∞ (fun s=>d s j) (Icc 0 h) := contDiffOn_pi.mp (contDiffOn_pi.mp sm.snd column) j
  have gr s : constantGap+x s 1=MovingChart.gap (x s) := by unfold constantGap MovingChart.gap; ring
  have rs : ContDiffOn ℝ ∞ (reciprocalCurve x) (Icc 0 h) :=
    (contDiffOn_const.add (xs 1)).inv (fun s hs=>by rw [gr]; exact (hot s hs).ne')
  have bs : ContDiffOn ℝ ∞ (burnCurve x) (Icc 0 h) := (contDiffOn_const.mul rs).exp
  let realize (f : ℝ→ℝ) (p : ContDiffOn ℝ ∞ f (Icc 0 h)) : Realized h t :=
    ⟨f,timeSeries h t f,At.mk p (fun _=>rfl)⟩
  let X j := realize _ (xs j)
  let D j := realize _ (ds j)
  let R := realize _ rs
  let B := realize _ bs
  let Z := evaluate (realizedOps hh ht) X D R B i
  have curve s : Z.curve s = MovingField.tangent (x s) (d s) i := by
    let r := (reciprocalCurve x) s
    let b := (burnCurve x) s
    have equiv : Z.curve s = evaluate scalarOps (x s) (d s) r b i := by fin_cases i <;> rfl
    have rr : r=(MovingChart.gap (x s))⁻¹ := congrArg Inv.inv (gr s)
    have bb : b=MovingField.burn (x s) := congrArg (fun z : ℝ=>Real.exp (-leftParam*z)) rr
    rw [equiv,rr,bb,eval_tangent]
  have seq : Z.seq n = tangentSeries (stateSeries h t x) (stateSeries h t d)
      (timeSeries h t (reciprocalCurve x)) (timeSeries h t (burnCurve x)) n i := by fin_cases i <;> rfl
  have dc s (hs : s∈Icc 0 h) : HasDerivWithinAt (fun s=>d s i) (Z.curve s) (Icc 0 h) s := by
    rw [curve]
    exact hasDerivWithinAt_pi.mp (hasDerivWithinAt_pi.mp (ode s hs).snd column) i
  exact (coefficient_of_ode hh dc n ht).trans
    (congrArg (fun z=>h/(n+1:ℝ)*z) ((At.eqn Z.cert n).trans seq))

#print axioms variation_recurrence
end HopfSpec.MovingTaylor
