import QuadraticTaylorVariation

noncomputable section
open Set Finset
open scoped ContDiff
namespace HopfSpec.MovingTaylor

open private At At.mk At.eqn At.smooth At.add At.scale At.mul constantSeries from QuadraticTaylorState

def inverseDirection (r de : Sequence) : Sequence := fun k => -1 * convolution (convolution r r) de k
def burnDirection (a : ℝ) (r de b : Sequence) : Sequence :=
  convolution b (fun k => -a*inverseDirection r de k)

def invDualStep (e de r dr : Sequence) (n : ℕ) :=
  -1 * (dr 0*(∑ k ∈ range (n+1), e (k+1)*r (n-k)) +
    r 0*(∑ k ∈ range (n+1), (de (k+1)*r (n-k)+e (k+1)*dr (n-k))))

def expDualStep (a : ℝ) (r dr b db : Sequence) (n : ℕ) :=
  (-a/(n+1:ℝ)) * ∑ k ∈ range (n+1), ((((k:ℝ)+1)*dr (k+1))*b (n-k)+
    (((k:ℝ)+1)*r (k+1))*db (n-k))

private theorem AT {h t f} (p : ContDiffOn ℝ ∞ f (Icc 0 h)) : At h t f (timeSeries h t f) :=
  At.mk p (fun _=>rfl)

/-- Directional coefficients of the reciprocal factor satisfy the triangular solver recurrence,
including a free nonzero directional component in the zeroth energy coefficient. -/
theorem inverse_dual_recurrence {d h t : ℝ} {e w : ℝ→ℝ} (hh : 0<h) (ht : t∈Icc 0 h)
    (he : ContDiffOn ℝ ∞ e (Icc 0 h)) (hw : ContDiffOn ℝ ∞ w (Icc 0 h))
    (pos : ∀ s∈Icc 0 h, 0<d+e s) :
    let E := timeSeries h t e
    let W := timeSeries h t w
    let R := timeSeries h t (reciprocalGap d e)
    let D := inverseDirection R W
    D 0 = (-1*R 0*R 0)*W 0 ∧ ∀ n, D (n+1) = invDualStep E W R D n := by
  let r := reciprocalGap d e
  let E := timeSeries h t e
  let W := timeSeries h t w
  let R := timeSeries h t r
  let D := inverseDirection R W
  let g := fun s => d+e s
  let v := fun s => -1*(r s*r s*w s)
  have gr s (hs : s∈Icc 0 h) : g s*r s=1 := mul_inv_cancel₀ (pos s hs).ne'
  have rr : At h t r R := AT ((contDiffOn_const.add he).inv (fun s hs => (pos s hs).ne'))
  have ww : At h t w W := AT hw
  have dd : At h t v D := (((rr.mul rr hh ht).mul ww hh ht).scale (-1) hh ht)
  have gg := (constantSeries h t d).add (AT (t:=t) he) hh ht
  have gD := gg.mul dd hh ht
  have wR := ww.mul rr hh ht
  have z := gD.add wR hh ht
  have eq : EqOn (fun s => g s*v s+w s*r s) (fun _=>0) (Icc 0 h) := by
    intro s hs
    change g s*(-1*(r s*r s*w s))+w s*r s=0
    linear_combination -(r s*w s)*(gr s hs)
  have D0 : D 0=(-1*R 0*R 0)*W 0 := by simp [D,inverseDirection,convolution]
  refine ⟨D0,?_⟩
  intro n
  have zer : coefficient (fun s=>g s*v s+w s*r s) h (n+1) t=0 := by
    unfold coefficient
    rw [iteratedDerivWithin_congr eq ht]
    simpa [coefficient] using At.eqn (constantSeries h t 0) (n+1)
  have ident := (At.eqn z (n+1)).symm.trans zer
  change convolution (fun k => (if k=0 then d else 0)+E k) D (n+1)+convolution W R (n+1)=0 at ident
  simp only [convolution,Finset.sum_range_succ' (n:=n+1),Nat.succ_sub_succ_eq_sub,
    Nat.sub_zero,Nat.succ_ne_zero,if_false,if_true,zero_add] at ident
  have rbase : (d+E 0)*R 0=1 := by simpa [E,R,timeSeries,coefficient] using gr t ht
  have rec : R (n+1)=-R 0*(∑ k ∈ range (n+1), E (k+1)*R (n-k)) :=
    reciprocal_coefficient hh he pos n ht
  change D (n+1)=invDualStep E W R D n
  rw [invDualStep,Finset.sum_add_distrib,D0]
  rw [rec] at ident
  linear_combination (norm := ring_nf) R 0*ident - D (n+1)*(rbase)


/-- Differentiated exponential triangular step for an arbitrary smooth real direction q. -/
theorem exponential_dual_recurrence (a : ℝ) {h t : ℝ} {r q : ℝ→ℝ} (hh : 0<h)
    (ht : t∈Icc 0 h) (hr : ContDiffOn ℝ ∞ r (Icc 0 h)) (hq : ContDiffOn ℝ ∞ q (Icc 0 h)) :
    let R := timeSeries h t r
    let Q := timeSeries h t q
    let B := timeSeries h t (exponentialFactor a r)
    let D := convolution B (fun k => -a*Q k)
    D 0=B 0*(-a*Q 0) ∧ ∀ n, D (n+1)=expDualStep a R Q B D n := by
  let I := Icc 0 h
  let b := exponentialFactor a r
  let v := fun s => b s*(-a*q s)
  let R := timeSeries h t r
  let Q := timeSeries h t q
  let B := timeSeries h t b
  let D := convolution B (fun k => -a*Q k)
  let ar := derivWithin r I
  let aq := derivWithin q I
  have ud := uniqueDiffOn_Icc hh
  have ds {f : ℝ→ℝ} (hf : ContDiffOn ℝ ∞ f I) s (hs:s∈I) :
      HasDerivWithinAt f (derivWithin f I s) I s := (hf.differentiableOn (by simp) s hs).hasDerivWithinAt
  have hb : ContDiffOn ℝ ∞ b I := (contDiffOn_const.mul hr).exp
  have br : At h t b B := AT hb
  have vD : At h t v D := br.mul ((AT (t:=t) hq).scale (-a) hh ht) hh ht
  have ode s (hs : s∈I) : HasDerivWithinAt v (-a*(aq s*b s+ar s*v s)) I s := by
    have db := ((ds hr s hs).const_mul (-a)).exp
    convert db.mul ((ds hq s hs).const_mul (-a)) using 1
    dsimp only [v,b,exponentialFactor,ar,aq]
    ring
  have arS := AT (t:=t) (hr.derivWithin ud (by simp : ∞+1≤∞))
  have aqS := AT (t:=t) (hq.derivWithin ud (by simp : ∞+1≤∞))
  have fS := (((aqS.mul br hh ht).add (arS.mul vD hh ht) hh ht).scale (-a) hh ht)
  have scale {f : ℝ→ℝ} (hf : ContDiffOn ℝ ∞ f I) k :
      h * timeSeries h t (derivWithin f I) k = ((k:ℝ)+1)*timeSeries h t f (k+1) := by
    have e := coefficient_of_ode hh (ds hf) k ht
    change h * coefficient _ h k t = ((k:ℝ)+1)*coefficient f h (k+1) t
    rw [e]
    field_simp [show (k:ℝ)+1≠0 by positivity]
  refine ⟨by change D 0=B 0*(-a*Q 0); simp [D,convolution],?_⟩
  intro n
  change D (n+1)=expDualStep a R Q B D n
  rw [←At.eqn vD (n+1),coefficient_of_ode hh ode n ht,At.eqn fS n]
  unfold expDualStep convolution
  rw [←Finset.sum_add_distrib]
  rw [show h/(n+1:ℝ)*(-a*∑ k ∈ range (n+1),
      (timeSeries h t (derivWithin q I) k*B (n-k)+timeSeries h t (derivWithin r I) k*D (n-k))) =
      (-a/(n+1:ℝ))*(h*∑ k ∈ range (n+1),
      (timeSeries h t (derivWithin q I) k*B (n-k)+timeSeries h t (derivWithin r I) k*D (n-k))) by ring]
  rw [Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro k _
  simp only [mul_add,←mul_assoc,scale hq k,scale hr k,R,Q]


theorem ignition_dual_recurrence (a : ℝ) {d h t : ℝ} {e w : ℝ→ℝ} (hh : 0<h)
    (ht : t∈Icc 0 h) (he : ContDiffOn ℝ ∞ e (Icc 0 h)) (hw : ContDiffOn ℝ ∞ w (Icc 0 h))
    (pos : ∀ s∈Icc 0 h, 0<d+e s) :
    let E := timeSeries h t e
    let W := timeSeries h t w
    let R := timeSeries h t (reciprocalGap d e)
    let B := timeSeries h t (exponentialFactor a (reciprocalGap d e))
    let D := inverseDirection R W
    let V := burnDirection a R W B
    D 0=(-1*R 0*R 0)*W 0 ∧ V 0=B 0*(-a*D 0) ∧
      ∀ n, D (n+1)=invDualStep E W R D n ∧ V (n+1)=expDualStep a R D B V n := by
  let r := reciprocalGap d e
  let q := fun s => -1*(r s*r s*w s)
  have hr : ContDiffOn ℝ ∞ r (Icc 0 h) := (contDiffOn_const.add he).inv (fun s hs => (pos s hs).ne')
  have rr := AT (t:=t) hr
  have qq := (((rr.mul rr hh ht).mul (AT (t:=t) hw) hh ht).scale (-1) hh ht)
  have eq : timeSeries h t q = inverseDirection (timeSeries h t r) (timeSeries h t w) :=
    funext (fun n => At.eqn qq n)
  have t₁ := inverse_dual_recurrence hh ht he hw pos
  have t₂ := exponential_dual_recurrence a hh ht hr (show ContDiffOn ℝ ∞ q (Icc 0 h) from At.smooth qq)
  dsimp only at t₂
  rw [eq] at t₂
  exact ⟨t₁.1,t₂.1,fun n=>⟨t₁.2 n,t₂.2 n⟩⟩

/-- True variational columns on a closed physical substep satisfy the differentiated
reciprocal and exponential solver loops, including both normalized zeroth coefficients. -/
theorem variational_ignition_dual {h : ℝ} (hh : 0<h) {y : ℝ→MovingField.Variations}
    (ode : ∀ s∈Icc 0 h, HasDerivWithinAt y (MovingField.variationalField (y s)) (Icc 0 h) s)
    (hot : ∀ s∈Icc 0 h, 0<MovingChart.gap (y s).1)
    {t : ℝ} (ht : t∈Icc 0 h) (j : Fin 4) :
    let x := fun s => (y s).1
    let E := stateSeries h t x 1
    let W := stateSeries h t (fun s=>(y s).2 j) 1
    let R := timeSeries h t (reciprocalCurve x)
    let B := timeSeries h t (burnCurve x)
    let D := inverseDirection R W
    let V := burnDirection leftParam R W B
    D 0=(-1*R 0*R 0)*W 0 ∧ V 0=B 0*(-leftParam*D 0) ∧
      ∀ n, D (n+1)=invDualStep E W R D n ∧ V (n+1)=expDualStep leftParam R D B V n := by
  have sm := MovingField.variational_solution_smooth hh ode hot
  apply ignition_dual_recurrence leftParam hh ht (contDiffOn_pi.mp sm.fst 1)
    (contDiffOn_pi.mp (contDiffOn_pi.mp sm.snd j) 1)
  intro s hs
  have z := hot s hs
  unfold MovingChart.gap at z
  unfold constantGap
  linarith only [z]

#print axioms variational_ignition_dual
#print axioms exponential_dual_recurrence
#print axioms inverse_dual_recurrence
end HopfSpec.MovingTaylor




