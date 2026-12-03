import Round2nFrozenLeft
import Round2nResult

noncomputable section
namespace HopfSpec.MixedReport
open LeftFrame LeftArc.WeightedBatch Metric

abbrev SegmentEndpoints := Fin 676 → ProfilePoint → ProfilePoint

def segmentRow (i : Fin 676) (k : Fin 4) : Row := ⟨2+4*i.val+k.val,by omega⟩

/-- Two graph conditions, then propagated source minus successor in each of 676 segments.
The final two slots are reserved for the phase and fresh boundary equations. -/
def graphAndJumps (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (H : SegmentEndpoints) (z : RowArray) (q : Row) : ℝ :=
  if h : q.val < 2 then graphRows b X frozenLeft (nodes z 0) ⟨q.val,h⟩
  else if h' : q.val < 2706 then
    let i : Fin 676 := ⟨(q.val-2)/4,by omega⟩
    (H i (nodes z i.castSucc) - nodes z i.succ) ⟨(q.val-2)%4,by omega⟩
  else 0

def systemResidual (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (H : SegmentEndpoints) := assembledResidual (graphAndJumps b X H)

def systemConditions (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (H : SegmentEndpoints) (z : RowArray) : Prop :=
  graphRows b X frozenLeft (nodes z 0)=0 ∧
  (∀ i : Fin 676, H i (nodes z i.castSucc)=nodes z i.succ) ∧
  QuadraticZeroSection.phaseResidual (nodes z 672)=0 ∧ nodes z 676 2+nodes z 676 3=1

private theorem reserved (b X H) (z : RowArray) :
    graphAndJumps b X H z 2706=0 ∧ graphAndJumps b X H z 2707=0 := by
  constructor <;> rfl

private theorem offClosure {q : Row} (hq : q.val<2706) (z : RowArray) :
    closureRows z q=0 := by
  have h₁ : q ≠ 2706 := by intro e; subst q; exact (by decide : ¬(2706:Row).val<2706) hq
  have h₂ : q ≠ 2707 := by intro e; subst q; exact (by decide : ¬(2707:Row).val<2706) hq
  simp [closureRows,Pi.single_apply,h₁,h₂,Ne.symm h₁,Ne.symm h₂]

private theorem leftValue (b X H) (z : RowArray) (i : Fin 2) :
    systemResidual b X H z ⟨i.val,by omega⟩=graphRows b X frozenLeft (nodes z 0) i := by
  change graphAndJumps _ _ _ z _ + closureRows z _ = _
  rw [offClosure (by change i.val<2706; omega),add_zero]
  simp [graphAndJumps,i.isLt]

theorem system_jump (b X H) (z : RowArray) (i : Fin 676) (k : Fin 4) :
    systemResidual b X H z (segmentRow i k)=H i (nodes z i.castSucc) k-nodes z i.succ k := by
  have small : (segmentRow i k).val<2706 := by unfold segmentRow; dsimp; omega
  have large : ¬(segmentRow i k).val<2 := by unfold segmentRow; dsimp; omega
  change graphAndJumps _ _ _ z _ + closureRows z _ = _
  rw [offClosure small,add_zero]
  unfold graphAndJumps
  rw [dif_neg large,dif_pos small]
  have si : (⟨((segmentRow i k).val-2)/4,by omega⟩ : Fin 676)=i := by
    apply Fin.ext
    dsimp [segmentRow]
    omega
  have sk : (⟨((segmentRow i k).val-2)%4,by omega⟩ : Fin 4)=k := by
    apply Fin.ext
    dsimp [segmentRow]
    omega
  simp only [si,sk,Pi.sub_apply]

theorem system_zero_iff (b X H) (z : RowArray) :
    systemResidual b X H z=0 ↔ systemConditions b X H z := by
  constructor
  · intro e
    refine ⟨?_,?_,closure_conditions (reserved b X H z) e⟩
    · funext i
      exact (leftValue b X H z i).symm.trans (congrFun e _)
    · intro i
      funext k
      exact sub_eq_zero.mp ((system_jump b X H z i k).symm.trans (congrFun e _))
  · rintro ⟨left,jumps,phase,cold⟩
    funext q
    by_cases h : q.val<2
    · exact (leftValue b X H z ⟨q.val,h⟩).trans (congrFun left _)
    by_cases h' : q.val<2706
    · let i : Fin 676 := ⟨(q.val-2)/4,by omega⟩
      let k : Fin 4 := ⟨(q.val-2)%4,by omega⟩
      have e : segmentRow i k=q := by apply Fin.ext; dsimp [segmentRow,i,k]; omega
      rw [←e,system_jump,jumps,sub_self,Pi.zero_apply]
    · have e : q=2706 ∨ q=2707 := by
        have : q.val=2706 ∨ q.val=2707 := by omega
        rcases this with e|e <;> [left;right] <;> exact Fin.ext e
      rcases e with e|e <;> subst q <;>
        simp [systemResidual,assembledResidual,closureRows,Pi.single_apply,phase,coldError,
          cold,(reserved b X H z).1,(reserved b X H z).2]

def systemRemainder (b X H) (z : RowArray) := frozenMap (graphAndJumps b X H z)-scaledJumps 43 z

/-- Once the remaining center and secant budgets are certified, all four boundary
conditions and all 676 matching equations admit a unique node correction in the unit box. -/
theorem system_matching_of_bounds (b X H)
    (df : ∀ z ∈ ball (0:RowArray) 1, DifferentiableAt ℝ (graphAndJumps b X H) z)
    {B k : ℝ} (hk : 0≤k) (center : ‖systemRemainder b X H 0‖≤B) (room : B+k<41/100)
    (rest : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x)-scaledTrial 43 (y-x)-scaledBoundaryTrial (y-x)-
        (systemRemainder b X H y-systemRemainder b X H x)‖ ≤ k*‖y-x‖) :
    ∃ z ∈ ball (0:RowArray) 1, systemConditions b X H z ∧
      ∀ y ∈ closedBall (0:RowArray) 1, systemConditions b X H y → y=z := by
  obtain ⟨_,⟨z,hz,zero,_,_,uniq⟩,_⟩ := first507_physical_matching_test
    (graphAndJumps b X H) (systemRemainder b X H) (reserved b X H)
    (fun z _ => by unfold systemRemainder; abel) df hk center room rest
  exact ⟨z,hz,(system_zero_iff b X H z).mp zero,fun y hy c =>
    uniq y hy ((system_zero_iff b X H y).mpr c)⟩

#print axioms system_zero_iff
#print axioms system_matching_of_bounds
end HopfSpec.MixedReport
