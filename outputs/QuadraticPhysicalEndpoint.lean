import QuadraticFlowComparison
import QuadraticPropagator
import QuadraticField

noncomputable section
namespace HopfSpec.QuadraticFlow
open LeftArc TransitionQuarter TransitionNodes
open LeftArcNodes (dyadicMatrix)
open private center_data box_entry in HopfSpec.TransitionQuarter.actual_segments

theorem center_endpoint {U : NodeEvolution} (flow : QuarterFlow U)
    (n : Fin 325) (hn : n.val < 146) :
    let c := center n
    ‖U (1/4) c-(dyadicMatrix.mulVec c+QuadraticTable.B.mulVec (QuadraticTable.tensor c c))‖ ≤
      (564/10^15)*‖c‖+(1/1000)*‖c‖^2+40000*‖c‖^3 := by
  obtain ⟨L,l0,leq⟩ := linear_reference
  let c := center n
  let P := fun x => QuadraticTable.P x x
  let Q := fun x => QuadraticField.Q x x
  let D := fun x => QuadraticTable.P (baseMatrix x) x + QuadraticTable.P x (baseMatrix x)
  have qt : (1/4:ℝ) ∈ quarter := ⟨by norm_num,le_rfl⟩
  have a := orbit_comparison Q P D
    (fun x hx => (QuadraticField.cubic_remainder hx).trans
      (mul_le_mul_of_nonneg_right (by norm_num) (by positivity)))
    QuadraticField.Q_diag_lipschitz (fun _ _ hz => QuadraticTable.P_deriv hz)
    (fun z => (QuadraticTable.homological z).trans
      (mul_le_mul_of_nonneg_right (by norm_num) (sq_nonneg _)))
    flow n hn l0 leq qt
  let z := L (1/4) c
  let m := dyadicMatrix.mulVec c
  let r := ‖c‖
  let α : ℝ := 564/10^15
  have hr : 0 ≤ r := norm_nonneg _
  have small : r ≤ 1/10^6 := (box_entry n hn).1
  have e := BurntQuarterMatrix.matrix_error_of_rate calibrated_rate_mem l0 leq
  have zm : ‖z-m‖ ≤ α*r := e c
  have sizez : ‖z‖ ≤ 2*r := by
    obtain ⟨u,b⟩ := center_data flow n hn l0 leq qt
    have tri := norm_le_norm_add_norm_sub (U (1/4) c) z
    change ‖U (1/4) c-z‖ ≤ 48*r^2 at b
    change ‖U (1/4) c‖ ≤ 23/20*r at u
    nlinarith only [tri,u,b,mul_le_mul_of_nonneg_right small hr,hr]
  have sizem : ‖m‖ ≤ 3*r := by
    have tri := norm_le_norm_add_norm_sub z m
    dsimp only [α] at zm
    linarith only [tri,zm,sizez,hr]
  have pp : ‖P z-P m‖ ≤ 53*(2*r+3*r)*(α*r) :=
    (QuadraticTable.P_diff z m).trans
      (mul_le_mul (mul_le_mul_of_nonneg_left (add_le_add sizez sizem) (by norm_num))
        zm (norm_nonneg _) (by positivity))
  have cp : ‖L (1/4) (P c)-dyadicMatrix.mulVec (P c)‖ ≤ α*(53*r*r) :=
    (e (P c)).trans (mul_le_mul_of_nonneg_left (QuadraticTable.P_bound c c) (by norm_num [α]))
  have changeEnd : ‖(z+P z-L (1/4) (P c))-(m+P m-dyadicMatrix.mulVec (P c))‖ ≤
      α*r+(4/10000)*r^2 := by
    rw [show (z+P z-L (1/4) (P c))-(m+P m-dyadicMatrix.mulVec (P c)) =
       ((z-m)+(P z-P m))-(L (1/4) (P c)-dyadicMatrix.mulVec (P c)) by abel]
    apply ((norm_sub_le _ _).trans (add_le_add_right (norm_add_le _ _) _)).trans
    dsimp only [α] at pp cp zm ⊢
    nlinarith only [pp,cp,zm,sq_nonneg r]
  change ‖U (1/4) c-(m+QuadraticTable.B.mulVec (QuadraticTable.tensor c c))‖ ≤ _
  rw [QuadraticTable.B_apply,←add_sub_assoc]
  have tri := norm_sub_le_norm_sub_add_norm_sub (U (1/4) c)
    (z+P z-L (1/4) (P c)) (m+P m-dyadicMatrix.mulVec (P c))
  apply tri.trans
  change ‖U (1/4) c-(z+P z-L (1/4) (P c))‖ ≤ (6/10000)*r^2+40000*r^3 at a
  linarith only [a,changeEnd]

theorem corrected_jump {U : NodeEvolution} (flow : QuarterFlow U) (s : Fin 324) (hs : s.val<146)
    (k : Fin 4) :
    let c := center s.castSucc
    let y := center s.succ
    |U (1/4) c k-y k| ≤
      |(dyadicMatrix.mulVec c k + QuadraticTable.B.mulVec (QuadraticTable.tensor c c) k)-y k|+
        (564/10^15)*‖c‖+(1/1000)*‖c‖^2+40000*‖c‖^3 := by
  let c := center s.castSucc
  let y := center s.succ
  let v := dyadicMatrix.mulVec c+QuadraticTable.B.mulVec (QuadraticTable.tensor c c)
  have e := (norm_le_pi_norm (U (1/4) c-v) k).trans (center_endpoint flow s.castSucc hs)
  have tri := norm_sub_le_norm_sub_add_norm_sub (U (1/4) c k) (v k) (y k)
  simp only [Pi.sub_apply,Real.norm_eq_abs] at tri e
  change |U (1/4) c k-y k| ≤ |v k-y k|+_+_+_
  linarith only [tri,e]

#print axioms center_endpoint
#print axioms corrected_jump
end HopfSpec.QuadraticFlow
