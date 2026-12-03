import Round2nLeftGraph
import Round2nLeftLabels

noncomputable section
namespace HopfSpec.LeftFrame
open MixedReport Metric

/-- Exact binary64 entries of the first two rows of the archived CSC Jacobian. -/
def frozenLeftCoeff : Fin 2 → Fin 4 → ℚ :=
  ![![6926553530299049/36028797018963968,899261891084245/1125899906842624,
      424470386609523/1125899906842624,3852902181894855/9007199254740992],
    ![0,0,-2790087226657107/9007199254740992,8564172562615231/9007199254740992]]

def frozenLeft : ProfilePoint →L[ℝ] CutoffPoint := ContinuousLinearMap.pi fun i =>
  (frozenLeftCoeff i 0 : ℝ) • ContinuousLinearMap.proj 0 +
  (frozenLeftCoeff i 1 : ℝ) • ContinuousLinearMap.proj 1 +
  (frozenLeftCoeff i 2 : ℝ) • ContinuousLinearMap.proj 2 +
  (frozenLeftCoeff i 3 : ℝ) • ContinuousLinearMap.proj 3

private theorem row_formula (b : SaddleBlocks) (v : CutoffPoint) (i : Fin 2) :
    frozenLeft (stableLift b v) i =
    ((frozenLeftCoeff i 0 : ℝ)*b.B + (frozenLeftCoeff i 1 : ℝ)*(b.gn-b.A))*v 0 +
    burntScale*((frozenLeftCoeff i 2 : ℝ)*b.m + (frozenLeftCoeff i 3 : ℝ)*b.rn)*v 1 := by
  change _*(b.B*(0+v 0)) + _*((b.gp-b.A)*0+(b.gn-b.A)*v 0) +
    _*(burntScale*b.m*(0+v 1)) + _*(burntScale*(b.rp*0+b.rn*v 1)) = _
  ring

/-- The original left rows are independent on the two discarded modal coordinates. -/
theorem frozenLeft_separates {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    SeparatesFreeKernel b frozenLeft := by
  intro x freeZero rowsZero
  let v := stableRows b x
  have lift : stableLift b v=x := stableLift_of_free_zero b freeZero
  have H := burnt_block_bounds base_mem hm
  have gas : (frozenLeftCoeff 0 0 : ℝ)*b.B + (frozenLeftCoeff 0 1 : ℝ)*(b.gn-b.A)<0 := by
    apply add_neg
    · exact mul_neg_of_pos_of_neg (by norm_num [frozenLeftCoeff]) (by rw [H.bEq]; norm_num)
    · exact mul_neg_of_pos_of_neg (by norm_num [frozenLeftCoeff]) (by linarith only [b.gn_neg,H.aBounds.1])
  have fuel : burntScale*((frozenLeftCoeff 1 2 : ℝ)*b.m + (frozenLeftCoeff 1 3 : ℝ)*b.rn)<0 := by
    apply mul_neg_of_pos_of_neg burntScale_pos
    exact add_neg (mul_neg_of_neg_of_pos
      (by exact_mod_cast (show frozenLeftCoeff 1 2 < 0 by decide +kernel)) b.m_pos)
      (mul_neg_of_pos_of_neg
        (by exact_mod_cast (show 0 < frozenLeftCoeff 1 3 by decide +kernel)) b.rn_neg)
  have row (i : Fin 2) := row_formula b v i
  have eqn (i : Fin 2) := (row i).symm.trans (by rw [lift,rowsZero]; rfl : frozenLeft (stableLift b v) i=0)
  have second := eqn 1
  simp only [show (frozenLeftCoeff 1 0 : ℝ)=0 by norm_num [frozenLeftCoeff],
    show (frozenLeftCoeff 1 1 : ℝ)=0 by norm_num [frozenLeftCoeff],zero_mul,zero_add] at second
  have sv : v 1=0 := (mul_eq_zero.mp second).resolve_left fuel.ne
  have first := eqn 0
  rw [sv,mul_zero,add_zero] at first
  have gv : v 0=0 := (mul_eq_zero.mp first).resolve_left gas.ne
  have zero : v=0 := by ext j; fin_cases j <;> assumption
  rw [←lift,zero,map_zero]

theorem frozenLeft_tail_iff {b X} (fr : Frame b X) {z : RowArray} (hz : z ∈ closedBall 0 1) :
    graphRows b X frozenLeft (nodes z 0) = 0 ↔
      ∃ w : ℝ → ProfilePoint, w 0=burntPoint+nodes z 0 ∧
        BurntTrapped leftParam (b.chart burntScale_pos.ne') burntRadius w :=
  graphRows_iff_tail fr (frozenLeft_separates fr.1.1)
    (enlarged_labels_fit fr.1.1 (first_node_left_labels fr.1.1 hz)).1

open private realized from LeftSection

theorem frozenLeft_decay {b X} (fr : Frame b X) {z : RowArray} (hz : z ∈ closedBall 0 1)
    (zero : graphRows b X frozenLeft (nodes z 0) = 0) :
    ∃ W : ℝ → ProfilePoint, W (-168)=burntPoint+nodes z 0 ∧
      (∀ t≤-168, HasDerivWithinAt W (profileField leftParam (W t)) (Set.Iic (-168)) t) ∧
      ∀ L≥0, dist (W (-168-L)) burntPoint ≤ (4/10^21)*Real.exp (-L/2000) := by
  have inside := (enlarged_labels_fit fr.1.1 (first_node_left_labels fr.1.1 hz)).1
  have eqn := (graphRows_zero fr (frozenLeft_separates fr.1.1) inside).mp zero
  obtain ⟨w,head,ode,decay⟩ := realized fr inside (-168)
  rw [←eqn] at head
  refine ⟨w,head,ode,fun L hL => (decay L hL).trans ?_⟩
  apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
  have bound := mem_ball_zero_iff.mp inside
  change ‖free b (nodes z 0)‖ < 2/10^23 at bound
  linarith only [bound]

#print axioms frozenLeft_separates
#print axioms frozenLeft_tail_iff
#print axioms frozenLeft_decay
end HopfSpec.LeftFrame
