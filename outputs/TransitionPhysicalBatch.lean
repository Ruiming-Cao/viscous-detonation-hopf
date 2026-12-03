import TransitionCenterTube
import TransitionTubeRemainder
import TransitionNodeDirections
import TransitionNodeBlocks

noncomputable section
namespace HopfSpec.TransitionQuarter
open LeftArc TransitionNodes
open LeftArcNodes (dyadicMatrix)

private theorem box_entry (n : Fin 325) (hn : n.val<146) :
    ‖center n‖ ≤ 1/10^6 ∧ ∀ x : ProfilePoint, ‖x-center n‖ ≤ (radius n : ℝ) →
      ‖x‖ ≤ quarterEntry := by
  have sz := size146 n hn
  have hw := (Rat.cast_pos (K:=ℝ)).mpr (radius_pos n)
  refine ⟨by linarith only [sz,hw],fun x hx => ?_⟩
  have d := norm_le_norm_add_norm_sub (center n) x
  rw [norm_sub_rev] at d
  dsimp only [quarterEntry]
  linarith only [sz,hx,d]

private theorem center_data {U : NodeEvolution} (flow : QuarterFlow U)
    (n : Fin 325) (hn : n.val<146) {L : ℝ → StateOperator}
    (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    {t : ℝ} (ht : t∈quarter) :
    ‖U t (center n)‖ ≤ 23/20*‖center n‖ ∧
    ‖U t (center n)-L t (center n)‖ ≤ 48*‖center n‖^2 := by
  let c := center n
  have hc := (box_entry n hn).1
  have he : ‖c‖≤quarterEntry := hc.trans (by norm_num [quarterEntry])
  have dom s (hs : s ∈ quarter) : ‖U s c‖ ≤ 1/10000 := by
    linarith only [flow.growth c he s hs,hc]
  have dr : ‖baseMatrix c-slowRate • c‖ ≤ ‖c‖/500 := by
    simpa only [c,slowRate,one_div,div_eq_inv_mul,mul_one] using physical_residual n (by omega)
  obtain ⟨h0,h1,h3⟩ := center_components n (by omega)
  have ed := slow_shadow (flow.initial c) (flow.trajectory c he) hc dom dr h0 h1 h3 ht
  have amp : Real.exp (slowRate*t) ≤ 9/8 := slow_factor_bound ht
  have d := norm_le_norm_add_norm_sub (slowPath c t) (U t c)
  rw [norm_sub_rev,slowPath,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] at d
  change ‖U t c-Real.exp (slowRate*t) • c‖ ≤ ‖c‖/64 at ed
  refine ⟨?_,directional_center_error (flow.initial c) (flow.trajectory c he) hc dom dr h0 h1 h3 l0 leq ht⟩
  change ‖U t c‖ ≤ _
  linarith only [d,ed,mul_le_mul_of_nonneg_right amp (norm_nonneg c),norm_nonneg c]

def localError (s : Fin 324) : ℝ :=
  119280*(23/20*‖center s.castSucc‖+71*(radius s.castSucc : ℝ))+
    46*‖center s.castSucc‖+9/10^12

/-- True center jump and actual Fréchet derivative over each entire entry box. -/
theorem actual_segments {U : NodeEvolution} (flow : QuarterFlow U)
    (s : Fin 324) (hs : s.val<146) :
    let c := center s.castSucc
    let y := center s.succ
    (∀ k, |U (1/4) c k-y k| ≤ |dyadicMatrix.mulVec c k-y k|+(564/10^15)*‖c‖+48*‖c‖^2) ∧
    ∀ x : ProfilePoint, ‖x-c‖ ≤ (radius s.castSucc : ℝ) →
      HasFDerivAt (U (1/4)) (fderiv ℝ (U (1/4)) x) x ∧
      ∀ h : ProfilePoint, ‖fderiv ℝ (U (1/4)) x h-(block s).mulVec h‖ ≤ localError s*‖h‖ := by
  obtain ⟨L,l0,leq⟩ := linear_reference
  let c := center s.castSucc
  let y := center s.succ
  let w : ℝ := radius s.castSucc
  let S := 23/20*‖c‖+71*w
  have hw : 0<w := (Rat.cast_pos (K:=ℝ)).mpr (radius_pos _)
  have n : s.castSucc.val<146 := hs
  have qt : (1/4:ℝ) ∈ quarter := ⟨by norm_num,le_rfl⟩
  have m := BurntQuarterMatrix.matrix_error_of_rate calibrated_rate_mem l0 leq
  constructor
  · intro k
    have cu := (center_data flow s.castSucc n l0 leq qt).2
    have e := (norm_le_pi_norm (U (1/4) c-L (1/4) c) k).trans cu
    have f := (norm_le_pi_norm (L (1/4) c-dyadicMatrix.mulVec c) k).trans (m c)
    have t := norm_sub_le_norm_sub_add_norm_sub (U (1/4) c k) (L (1/4) c k) (y k)
    have t' := norm_sub_le_norm_sub_add_norm_sub (L (1/4) c k) (dyadicMatrix.mulVec c k) (y k)
    change |U (1/4) c k-y k| ≤ _
    simp only [Pi.sub_apply,Real.norm_eq_abs] at e f t t'
    linarith only [e,f,t,t']
  · intro x hx
    have adm := (box_entry s.castSucc n).2 x hx
    have small : ‖c‖+w ≤ 1/10^6 := size146 _ n
    have hs0 : 0<S := by dsimp [S]; positivity
    have hs1 : S≤1/10000 := by dsimp [S]; linarith only [small,norm_nonneg c]
    have tube t (ht : t∈quarter) : ‖U t x‖≤S := by
      have d := norm_le_norm_add_norm_sub (U t c) (U t x)
      rw [norm_sub_rev] at d
      have cp := (flow.comparison t ht x c).trans (mul_le_mul_of_nonneg_left hx (by norm_num))
      dsimp only [S]
      linarith only [d,cp,(center_data flow s.castSucc n l0 leq ht).1]
    obtain ⟨V,_,reg,_⟩ := flow.variation x adm
    refine ⟨(reg _ qt).1.differentiableAt.hasFDerivAt,fun h => ?_⟩
    have e := ((fderiv ℝ (U (1/4)) x-L (1/4)).le_opNorm h).trans
      (mul_le_mul_of_nonneg_right (flow.tube_remainder l0 leq adm hs0 hs1 tube qt).2 (norm_nonneg h))
    have b := block_error_prefix s (by omega) h
    rw [norm_sub_rev] at b
    have t := norm_sub_le_norm_sub_add_norm_sub (fderiv ℝ (U (1/4)) x h) (L (1/4) h) ((block s).mulVec h)
    have t' := norm_sub_le_norm_sub_add_norm_sub (L (1/4) h) (dyadicMatrix.mulVec h) ((block s).mulVec h)
    change ‖fderiv ℝ (U (1/4)) x h-L (1/4) h‖ ≤ _ at e
    dsimp only [localError,S,w,c] at e ⊢
    linarith only [e,b,t,t',m h,norm_nonneg h]

#print axioms actual_segments
end HopfSpec.TransitionQuarter
