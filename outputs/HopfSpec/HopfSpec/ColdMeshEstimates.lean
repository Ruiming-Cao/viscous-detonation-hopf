import HopfSpec.ColdReverseStep
import HopfSpec.ODEMesh

noncomputable section
open Set Metric
namespace HopfSpec

/-- A Lipschitz constant for the reversed field on the full cold coordinate ball. -/
theorem reverse_cold_lipschitz {S : Set TailCoord} (small : ∀ x ∈ S, ‖x‖ ≤ 1/1000) :
    LipschitzOnWith (25 : NNReal) (fun x => -coldField x) S := by
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  let d := ‖x-y‖
  have dx (i : Fin 3) : |x i-y i| ≤ d := norm_le_pi_norm (x-y) i
  have sx (i : Fin 3) : |x i| ≤ 1/1000 := (norm_le_pi_norm x i).trans (small x hx)
  have sy (i : Fin 3) : |y i| ≤ 1/1000 := (norm_le_pi_norm y i).trans (small y hy)
  have prod {a b c e A B C E : ℝ} (ha : |a| ≤ A) (he : |e| ≤ E)
      (hab : |a-b| ≤ B) (hce : |c-e| ≤ C) :
      |a*c-b*e| ≤ A*C+B*E := by
    rw [show a*c-b*e = a*(c-e)+(a-b)*e by ring]
    refine (abs_add_le ..).trans ?_
    rw [abs_mul,abs_mul]
    exact add_le_add (mul_le_mul ha hce (abs_nonneg _) ((abs_nonneg _).trans ha))
      (mul_le_mul hab he (abs_nonneg _) ((abs_nonneg _).trans hab))
  have quad (i j : Fin 3) : |x i*x j-y i*y j| ≤ d/500 := by
    linarith only [prod (sx i) (sy j) (dx i) (dx j)]
  have x2 : |x 0*x 0| ≤ (1/1000:ℝ)^2 := by
    rw [abs_mul,pow_two]
    exact mul_le_mul (sx 0) (sx 0) (abs_nonneg _) (by norm_num)
  have cube (i : Fin 3) : |x 0*x 0*x i-y 0*y 0*y i| ≤ 3*d/10^6 := by
    linarith only [prod x2 (sy i) (quad 0 0) (dx i)]
  have pos : 0 ≤ d := norm_nonneg _
  have remn : ‖reverseColdRemainder x-reverseColdRemainder y‖ ≤ d := by
    apply (pi_norm_le_iff_of_nonneg pos).2
    intro i
    have xx := abs_le.mp (quad 0 0)
    have xy := abs_le.mp (quad 0 1)
    have xz := abs_le.mp (quad 0 2)
    have xxx := abs_le.mp (cube 0)
    have xxz := abs_le.mp (cube 2)
    fin_cases i
    · change |20*x 0*x 0-20*y 0*y 0| ≤ d
      exact abs_le.mpr ⟨by linarith only [xx.1,pos],by linarith only [xx.2,pos]⟩
    · change |20*x 0*(x 1+(gammaG*freshEnergy-1/2-x 0/2)*x 0)-
          20*y 0*(y 1+(gammaG*freshEnergy-1/2-y 0/2)*y 0)| ≤ d
      unfold gammaG freshEnergy
      apply abs_le.mpr
      constructor <;> linarith only [xx.1,xx.2,xy.1,xy.2,xxx.1,xxx.2,pos]
    · change |20*(2+x 0)*x 0*x 2-20*(2+y 0)*y 0*y 2| ≤ d
      apply abs_le.mpr
      constructor <;> linarith only [xz.1,xz.2,xxz.1,xxz.2,pos]
  rw [dist_eq_norm,dist_eq_norm,reverse_field_split,reverse_field_split,
    add_sub_add_comm,← map_sub]
  change _ ≤ 25*d
  linarith only [norm_add_le (reverseColdLinear (x-y)) (reverseColdRemainder x-reverseColdRemainder y),
    reverse_linear_bound (x-y),remn]

/-- Scalar bound for the displacement of a Taylor predictor over a step of width h. -/
def reverseTaylorMove (h : ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => reverseTaylorMove h n + h^(n+1)*((24:ℝ)^(n+1)/(n+1).factorial)

theorem reverse_polynomial_move (b : TailCoord) (n : ℕ) {s h : ℝ} (hs : s ∈ Icc 0 h) :
    ‖reversePolynomial b n s-b‖ ≤ reverseTaylorMove h n*‖b‖ := by
  induction n with
  | zero => simp [reversePolynomial,reverseTaylorMove]
  | succ n ih =>
    rw [reversePolynomial,add_sub_right_comm]
    have v : ‖s^(n+1) • reverseCoeff b (n+1)‖ ≤
        h^(n+1)*((24:ℝ)^(n+1)/(n+1).factorial*‖b‖) := by
      rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (pow_nonneg hs.1 _)]
      exact mul_le_mul (pow_le_pow_left₀ hs.1 hs.2 _) (reverse_coefficient_bound ..)
        (norm_nonneg _) (pow_nonneg (hs.1.trans hs.2) _)
    calc
      _ ≤ _ := norm_add_le _ _
      _ ≤ _ := add_le_add ih v
      _ = _ := by rw [reverseTaylorMove]; ring

theorem reverse_degree_six_defect (b : TailCoord) {s h : ℝ} (hs : s ∈ Icc 0 h) :
    ‖s^6 • reverseColdLinear (reverseCoeff b 6)‖ ≤ h^6*(24*(24^6/(6:ℕ).factorial*‖b‖)) := by
  rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (pow_nonneg hs.1 _)]
  exact mul_le_mul (pow_le_pow_left₀ hs.1 hs.2 _)
    ((reverse_linear_bound _).trans (mul_le_mul_of_nonneg_left (reverse_coefficient_bound b 6)
      (by norm_num))) (norm_nonneg _) (pow_nonneg (hs.1.trans hs.2) _)

def coldMeshPath (b : TailCoord) (t₀ t : ℝ) := reversePolynomial b 6 (t-t₀)

def coldMeshSlope (b : TailCoord) (t₀ t : ℝ) :=
  reverseColdLinear (coldMeshPath b t₀ t) - (t-t₀)^6 • reverseColdLinear (reverseCoeff b 6)

/-- Sufficient analytic conditions for a step; the rational budget separately checks
the initial error, step length and amplification by Grönwall's inequality. -/
theorem cold_mesh_step_data (b : TailCoord) {l r B R : ℝ} (q : StepBudget)
    (ordered : l ≤ r) (width : r-l ≤ q.width) (hb : ‖b‖ ≤ B)
    (tube : B+q.tube ≤ R) (small : R ≤ 1/1000)
    (lip : q.lip = 25) (speed : 24*R+60*R^2 ≤ q.speed)
    (move : reverseTaylorMove q.width 6*B ≤ q.tube)
    (defect : (q.width:ℝ)^6*(24*(24^6/(6:ℕ).factorial*B))+60*R^2 ≤ q.defect) :
    StepData (fun _ x => -coldField x) (coldMeshPath b l) (coldMeshSlope b l) l r q := by
  have base : coldMeshPath b l l=b := by simp [coldMeshPath,reverse_polynomial_zero]
  have onBall {x : TailCoord} (hx : x ∈ closedBall (coldMeshPath b l l) q.tube) : ‖x‖ ≤ R := by
    rw [base] at hx
    have tri := dist_triangle x b 0
    rw [dist_zero_right,dist_zero_right] at tri
    linarith only [tri,mem_closedBall.mp hx,hb,tube]
  have dt {t} (ht : t ∈ Icc l r) : t-l ∈ Icc 0 (q.width:ℝ) :=
    ⟨sub_nonneg.mpr ht.1,(sub_le_sub_right ht.2 l).trans width⟩
  have path {t} (ht : t ∈ Icc l r) : coldMeshPath b l t ∈ closedBall (coldMeshPath b l l) q.tube := by
    rw [base,mem_closedBall,dist_eq_norm]
    apply (reverse_polynomial_move b 6 (dt ht)).trans
    apply le_trans _ move
    apply mul_le_mul_of_nonneg_left hb
    have hw := ((dt ht).1.trans (dt ht).2)
    have pos (n : ℕ) : 0 ≤ reverseTaylorMove (q.width:ℝ) n := by
      induction n with
      | zero => exact le_rfl
      | succ n ih => rw [reverseTaylorMove]; exact add_nonneg ih (by positivity)
    exact pos 6
  refine ⟨ordered,width,fun _ _ => continuousOn_const,?_,?_,?_,fun _ ht => path ht,?_⟩
  · intro _ _
    rw [lip,show ((25:ℚ):ℝ).toNNReal = (25 : NNReal) by ext; norm_num]
    exact reverse_cold_lipschitz (fun _ hx => (onBall hx).trans small)
  · intro _ _ x hx
    rw [reverse_field_split]
    linarith only [norm_add_le (reverseColdLinear x) (reverseColdRemainder x),
      reverse_linear_bound x,onBall hx,reverse_remainder_bound small (onBall hx),speed]
  · intro t _
    simpa [coldMeshPath,coldMeshSlope,Function.comp_def] using
      ((reverse_polynomial_deriv b 6 (t-l)).scomp t ((hasDerivAt_id t).sub_const l)).hasDerivWithinAt
  · intro t ht
    have h := reverse_degree_six_defect b (dt (Ico_subset_Icc_self ht))
    have h' := reverse_remainder_bound small (onBall (path (Ico_subset_Icc_self ht)))
    have cut : (q.width:ℝ)^6*(24*(24^6/(6:ℕ).factorial*‖b‖)) ≤
        (q.width:ℝ)^6*(24*(24^6/(6:ℕ).factorial*B)) := by gcongr
    rw [dist_eq_norm,reverse_field_split]
    let v := (t-l)^6 • reverseColdLinear (reverseCoeff b 6)
    let n := reverseColdRemainder (coldMeshPath b l t)
    change ‖(reverseColdLinear _-v)-(reverseColdLinear _+n)‖ ≤ _
    rw [show (reverseColdLinear (coldMeshPath b l t)-v)-
        (reverseColdLinear (coldMeshPath b l t)+n) = -(v+n) by abel,norm_neg]
    exact (norm_add_le v n).trans ((add_le_add (h.trans cut) h').trans defect)

end HopfSpec
