import QuadraticTaylorProduct
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

noncomputable section
open Set Finset
open scoped ContDiff
namespace HopfSpec.MovingTaylor

def reciprocalGap (d : ℝ) (e : ℝ → ℝ) (s : ℝ) := (d+e s)⁻¹
def exponentialFactor (a : ℝ) (r : ℝ → ℝ) (s : ℝ) := Real.exp (-a*r s)

theorem ignition_initial_coefficients (a d h t : ℝ) (e : ℝ → ℝ) :
    coefficient (reciprocalGap d e) h 0 t = (d+e t)⁻¹ ∧
    coefficient (exponentialFactor a (reciprocalGap d e)) h 0 t =
      Real.exp (-a*(d+e t)⁻¹) := by simp [coefficient,reciprocalGap,exponentialFactor]

private theorem derivative_constant (c : ℝ) (s : Set ℝ) (n : ℕ) :
    iteratedDerivWithin (n+1) (fun _ : ℝ => c) s = fun _ => 0 := by
  induction n with
  | zero => funext x; rw [iteratedDerivWithin_succ,iteratedDerivWithin_zero]; simp
  | succ n ih => funext x; rw [iteratedDerivWithin_succ,ih]; simp

/-- The positive-order coefficients see only the varying energy; the constant
    gap contributes only to the zeroth multiplier. -/
theorem reciprocal_coefficient {d h : ℝ} {e : ℝ → ℝ} (hh : 0<h)
    (he : ContDiffOn ℝ ∞ e (Icc 0 h)) (pos : ∀ s∈Icc 0 h, 0<d+e s)
    (n : ℕ) {t : ℝ} (ht : t∈Icc 0 h) :
    coefficient (reciprocalGap d e) h (n+1) t =
      -(coefficient (reciprocalGap d e) h 0 t) *
      ∑ k ∈ range (n+1), coefficient e h (k+1) t * coefficient (reciprocalGap d e) h (n-k) t := by
  let g := fun s => d+e s
  let r := reciprocalGap d e
  have hg : ContDiffOn ℝ ∞ g (Icc 0 h) := contDiffOn_const.add he
  have hr : ContDiffOn ℝ ∞ r (Icc 0 h) := hg.inv (fun s hs => (pos s hs).ne')
  have cc := product_coefficient hh hg hr (n+1) ht
  have eqn : EqOn (fun s => g s*r s) (fun _=>1) (Icc 0 h) :=
    fun s hs => mul_inv_cancel₀ (pos s hs).ne'
  have lhs : coefficient (fun s=>g s*r s) h (n+1) t = 0 := by
    unfold coefficient
    rw [iteratedDerivWithin_congr eqn ht,derivative_constant]
    simp
  rw [lhs,Finset.sum_range_succ'] at cc
  have shift k : coefficient g h (k+1) t = coefficient e h (k+1) t := by
    unfold coefficient
    rw [show g = fun s=>d+e s from rfl, iteratedDerivWithin_const_add (Nat.zero_lt_succ k)]
  simp only [Nat.succ_sub_succ_eq_sub,Nat.sub_zero,shift] at cc
  have g0 : coefficient g h 0 t = d+e t := by simp [coefficient,g]
  have r0 : coefficient r h 0 t = (d+e t)⁻¹ := by simp [coefficient,r,reciprocalGap]
  change coefficient r h (n+1) t = -(coefficient r h 0 t) * _
  rw [g0] at cc
  rw [r0]
  field_simp [(pos t ht).ne']
  linarith only [cc]

/-- Coefficients of exp(-a r) from r's coefficients. The index k+1
    corresponds to the solver loop from 1 through the target order. -/
theorem exponential_coefficient (a : ℝ) {h : ℝ} {r : ℝ→ℝ} (hh : 0<h)
    (hr : ContDiffOn ℝ ∞ r (Icc 0 h)) (n : ℕ) {t : ℝ} (ht : t∈Icc 0 h) :
    coefficient (exponentialFactor a r) h (n+1) t =
      (-a/(n+1:ℝ)) * ∑ k ∈ range (n+1), ((k:ℝ)+1)*coefficient r h (k+1) t *
        coefficient (exponentialFactor a r) h (n-k) t := by
  let s := Icc 0 h
  let dr := derivWithin r s
  let u := fun x => -a*dr x
  let f := exponentialFactor a r
  have ud : UniqueDiffOn ℝ s := uniqueDiffOn_Icc hh
  have du x (hx : x∈s) : HasDerivWithinAt r (dr x) s x :=
    (hr.differentiableOn (by simp) x hx).hasDerivWithinAt
  have hdr : ContDiffOn ℝ ∞ dr s := hr.derivWithin ud (by simp)
  have hu : ContDiffOn ℝ ∞ u s := contDiffOn_const.mul hdr
  have hf : ContDiffOn ℝ ∞ f s := (contDiffOn_const.mul hr).exp
  have df x (hx : x∈s) : HasDerivWithinAt f (u x*f x) s x := by
    convert ((du x hx).const_mul (-a)).exp using 1
    dsimp [u,f,exponentialFactor]; ring
  change coefficient f h (n+1) t = _
  rw [coefficient_of_ode hh df n ht,product_coefficient hh hu hf n ht,Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  have cu : coefficient u h k t = -a*coefficient dr h k t := by
    unfold coefficient
    rw [show u = fun x => -a*dr x from rfl,iteratedDerivWithin_const_mul ht ud _ ((hdr t ht).of_le (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top k)).le)]
    ring
  rw [coefficient_of_ode hh du k ht,cu]
  change _ = -a/(n+1:ℝ)*(((k:ℝ)+1)*(h/((k:ℝ)+1)*coefficient dr h k t)*coefficient f h (n-k) t)
  field_simp [show (n:ℝ)+1≠0 by positivity,show (k:ℝ)+1≠0 by positivity]; ring

theorem ignition_coefficient (a d : ℝ) {h : ℝ} {e : ℝ→ℝ} (hh : 0<h)
    (he : ContDiffOn ℝ ∞ e (Icc 0 h)) (pos : ∀ s∈Icc 0 h, 0<d+e s)
    (n : ℕ) {t : ℝ} (ht : t∈Icc 0 h) :
    let r := reciprocalGap d e
    let b := exponentialFactor a r
    coefficient b h (n+1) t = (-a/(n+1:ℝ)) *
      ∑ k ∈ range (n+1), ((k:ℝ)+1)*coefficient r h (k+1) t * coefficient b h (n-k) t := by
  have g : ContDiffOn ℝ ∞ (fun x=>d+e x) (Icc 0 h) := contDiffOn_const.add he
  exact exponential_coefficient a hh (g.inv (fun x hx=>(pos x hx).ne')) n ht

#print axioms ignition_coefficient
#print axioms ignition_initial_coefficients
#print axioms reciprocal_coefficient
#print axioms exponential_coefficient
end HopfSpec.MovingTaylor
