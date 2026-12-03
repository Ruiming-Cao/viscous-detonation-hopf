import LeftArcDyadicJump

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticTable

abbrev QuadCoef := Fin 4 → Fin 4 → Fin 4 → ℝ
def flat (i j : Fin 4) : Fin 16 := ⟨4*i.val+j.val,by have := i.isLt; have := j.isLt; omega⟩
def tensor (x y : ProfilePoint) (k : Fin 16) : ℝ :=
  x ⟨k.val/4,by omega⟩ * y ⟨k.val%4,by omega⟩
def bil (p : QuadCoef) (x y : ProfilePoint) : ProfilePoint :=
  fun r => ∑ i, ∑ j, p r i j * x i * y j

theorem bil_bound {p : QuadCoef} {K : ℝ} (hK : 0≤K)
    (hr : ∀ r, (∑ i, ∑ j, |p r i j|) ≤ K) (x y : ProfilePoint) :
    ‖bil p x y‖ ≤ K*‖x‖*‖y‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro r
  change |∑ i, ∑ j, p r i j*x i*y j| ≤ _
  calc
    _ ≤ ∑ i, ∑ j, |p r i j| * ‖x‖ * ‖y‖ := by
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
      simp only [abs_mul]
      exact mul_le_mul (mul_le_mul_of_nonneg_left (norm_le_pi_norm x i) (abs_nonneg _))
        (norm_le_pi_norm y j) (abs_nonneg _) (by positivity)
    _ = (∑ i, ∑ j, |p r i j|)*‖x‖*‖y‖ := by simp only [Finset.sum_mul]
    _ ≤ _ := by gcongr; exact hr r

theorem bil_sub_left (p : QuadCoef) (x y z : ProfilePoint) :
    bil p (x-y) z = bil p x z-bil p y z := by
  funext r
  simp only [bil,Pi.sub_apply,mul_sub,sub_mul,Finset.sum_sub_distrib]

theorem bil_sub_right (p : QuadCoef) (x y z : ProfilePoint) :
    bil p x (y-z) = bil p x y-bil p x z := by
  funext r
  simp only [bil,Pi.sub_apply,mul_sub,Finset.sum_sub_distrib]

theorem bil_deriv (p : QuadCoef) {z : ℝ → ProfilePoint} {dz : ProfilePoint}
    {S : Set ℝ} {t : ℝ} (hz : HasDerivWithinAt z dz S t) :
    HasDerivWithinAt (fun s => bil p (z s) (z s)) (bil p dz (z t)+bil p (z t) dz) S t := by
  apply hasDerivWithinAt_pi.mpr
  intro r
  have comp (i : Fin 4) := (hasDerivWithinAt_pi.mp hz) i
  have d := HasDerivWithinAt.sum (u := Finset.univ) (fun i _ =>
    HasDerivWithinAt.sum (u := Finset.univ) (fun j _ =>
      ((comp i).const_mul (p r i j)).mul (comp j)))
  simpa only [bil,Pi.add_apply,Finset.sum_add_distrib] using d

end HopfSpec.QuadraticTable
