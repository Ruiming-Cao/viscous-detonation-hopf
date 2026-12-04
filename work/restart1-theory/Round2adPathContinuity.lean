import Round2adFrozenPaths

noncomputable section
open Set Filter Metric
open scoped NNReal Topology BoundedContinuousFunction
namespace HopfSpec.FrozenGreen

abbrev innerBall := closedBall (0 : ProfilePoint) (burntRadius/2)

theorem base_gain {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    ∀ i, 0 < |(-b.speeds) i| ∧ 1 ≤ (1000:ℝ≥0)*|(-b.speeds) i| := by
  have bd := burnt_block_bounds (a:=leftParam) (by constructor <;> norm_num [leftParam,rightParam]) hm
  intro i
  have d : 1/1000 ≤ |b.speeds i| := by
    fin_cases i
    · change _≤|b.gp|; rw [abs_of_pos b.gp_pos]; linarith only [bd.gasPlus.1]
    · change _≤|b.gn|; rw [abs_of_neg b.gn_neg]; linarith only [bd.gasMinus.2]
    · change _≤|b.rp|; rw [abs_of_pos b.rp_pos]; exact bd.fuelPlus.1
    · change _≤|b.rn|; rw [abs_of_neg b.rn_neg]; linarith only [bd.fuelMinus.2]
  simp only [Pi.neg_apply,abs_neg,NNReal.coe_ofNat]
  constructor <;> linarith only [d]

private theorem rzero (b : SaddleBlocks) (a : ℝ) : residual b a 0=0 := by
  simp [residual,chartResidual,(profile_end_equilibria a).2,modalPart]
  funext i; simp [modalPart]

def forcePath (b : SaddleBlocks) (a : ℝ) (u : Curves)
    (lip : LipschitzOnWith (1/8000) (residual b a) innerBall) (hu : ∀ t, u t∈innerBall) : Curves := by
  refine BoundedContinuousFunction.ofNormedAddCommGroup (fun t=> -residual b a (u t))
    ((lip.continuousOn.comp_continuous u.continuous hu).neg) ((1/8000:ℝ)*‖u‖) ?_
  intro t
  have h := lip.dist_le_mul _ (hu t) 0 (mem_closedBall_self (by norm_num [burntRadius]))
  rw [rzero,dist_zero_right,dist_zero_right] at h
  rw [norm_neg]
  exact h.trans (mul_le_mul_of_nonneg_left (u.norm_coe_le_norm t) (by norm_num))

private theorem label_sub (p q : CutoffPoint) : ‖labels p-labels q‖≤‖p-q‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro i
  fin_cases i
  · exact norm_le_pi_norm (p-q) 0
  · simp [labels]
  · exact norm_le_pi_norm (p-q) 1
  · simp [labels]

theorem compare_selected {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {a d : ℝ} {p q : CutoffPoint} {u v : Curves}
    (ru : Represents b a p u) (rv : Represents b d q v)
    (la : LipschitzOnWith (1/8000) (residual b a) innerBall)
    (ld : LipschitzOnWith (1/8000) (residual b d) innerBall)
    (hu : ∀ t, u t ∈ innerBall) (hv : ∀ t, v t ∈ innerBall) {ε : ℝ} (ep : 0≤ε)
    (osc : ∀ z∈innerBall, ‖residual b a z-residual b d z‖≤ε) :
    ‖u-v‖ ≤ 2*‖p-q‖+2000*ε := by
  let f := forcePath b a u la hu
  let g := forcePath b d v ld hv
  have h1 := represented_solver ru (base_gain hm) f (fun _ _=>rfl)
  have h2 := represented_solver rv (base_gain hm) g (fun _ _=>rfl)
  have eqn : u-v=solver (-b.speeds) 1000 (base_gain hm) (labels p-labels q,f-g) := by
    calc u-v = solver (-b.speeds) 1000 (base_gain hm) (labels p,f) -
          solver (-b.speeds) 1000 (base_gain hm) (labels q,g) := congrArg₂ (·-·) h1 h2
         _ = _ := (map_sub _ _ _).symm
  have forcebd : ‖f-g‖≤ (1/8000:ℝ)*‖u-v‖+ε := by
    apply (BoundedContinuousFunction.norm_le (by positivity)).mpr
    intro t
    change ‖-residual b a (u t)- -residual b d (v t)‖≤_
    rw [neg_sub_neg,norm_sub_rev]
    have dif := la.dist_le_mul _ (hu t) _ (hv t)
    rw [dist_eq_norm,dist_eq_norm] at dif
    exact (norm_sub_le_norm_sub_add_norm_sub _ (residual b a (v t)) _).trans
      (add_le_add (dif.trans (mul_le_mul_of_nonneg_left ((u-v).norm_coe_le_norm t) (by norm_num)))
        (osc _ (hv t)))
  have bd := solver_bound (-b.speeds) 1000 (base_gain hm) (labels p-labels q) (f-g)
  rw [←eqn] at bd
  norm_num only [NNReal.coe_ofNat] at bd
  linarith only [label_sub p q,bd,forcebd,norm_nonneg (p-q),ep]

#print axioms compare_selected
end HopfSpec.FrozenGreen
