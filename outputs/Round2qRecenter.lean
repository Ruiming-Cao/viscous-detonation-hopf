import Round2pFour

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport
open FrozenMatching LeftArc.WeightedBatch LeftFrame

/-- Physical translation of the last node, in original (v,e,z,j) units. -/
def terminalShift : ProfilePoint := ![366/10^18,404/10^18,0,0]

def physicalNodes (p : NodeArray) : NodeArray := fun i =>
  if i=676 then p i+terminalShift else p i

def recenteredEndpoints (H : SegmentEndpoints) : SegmentEndpoints := fun i x =>
  if i=675 then H i x-terminalShift else H i x

theorem terminal_plane (x : ProfilePoint) :
    (x+terminalShift) 2+(x+terminalShift) 3=x 2+x 3 := by simp [terminalShift]

theorem physicalNodes_src (p : NodeArray) (i : Fin 676) :
    physicalNodes p i.castSucc = p i.castSucc := by
  have h : i.castSucc ≠ 676 := by intro he; have := congrArg Fin.val he; change i.val=676 at this; omega
  simp [physicalNodes,h]

theorem physical_jumps_iff (H : SegmentEndpoints) (p : NodeArray) (i : Fin 676) :
    recenteredEndpoints H i (p i.castSucc) = p i.succ ↔
    H i (physicalNodes p i.castSucc) = physicalNodes p i.succ := by
  rw [physicalNodes_src]
  by_cases h : i=675
  · subst i
    simp only [recenteredEndpoints,if_pos rfl,physicalNodes,show (675:Fin 676).succ=676 from rfl]
    exact sub_eq_iff_eq_add
  · have h' : i.succ ≠ 676 := by
      intro e; apply h; apply Fin.ext
      have n := congrArg Fin.val e
      change i.val+1=676 at n
      change i.val=675
      omega
    simp [recenteredEndpoints,physicalNodes,h,h']

theorem recentered_system_iff (b X) (H : SegmentEndpoints) (z : RowArray) :
    systemConditions b X (recenteredEndpoints H) z ↔
    graphRows b X frozenLeft (physicalNodes (nodes z) 0)=0 ∧
      (∀ i : Fin 676, H i (physicalNodes (nodes z) i.castSucc)=physicalNodes (nodes z) i.succ) ∧
      QuadraticZeroSection.phaseResidual (physicalNodes (nodes z) 672)=0 ∧
      physicalNodes (nodes z) 676 2 + physicalNodes (nodes z) 676 3 = 1 := by
  have zero : physicalNodes (nodes z) 0=nodes z 0 := if_neg (by decide)
  have phase : physicalNodes (nodes z) 672=nodes z 672 := if_neg (by decide)
  have last : physicalNodes (nodes z) 676=nodes z 676+terminalShift := if_pos rfl
  simp only [systemConditions,physical_jumps_iff,zero,phase,last,terminal_plane]

/-- Signed action of the last four frozen matrix columns on the physical translation. -/
def terminalShiftAction (q : Row) : ℝ :=
  (∑ k : Fin 4, (entry q (segmentRow 675 k):ℝ)*terminalShift k)/(rowWeight q:ℝ)

theorem four_action_recentered (H : SegmentEndpoints) (p : NodeArray) (q : Row) :
    fourJumpAction (recenteredEndpoints H) p q = fourJumpAction H p q-terminalShiftAction q := by
  let a := fun i : Fin 4 => ∑ k : Fin 4, (entry q (segmentRow (fourArc i) k):ℝ)*
    (H (fourArc i) (p (fourArc i).castSucc) k - p (fourArc i).succ k)
  let r := fun i : Fin 4 => ∑ k : Fin 4, (entry q (segmentRow (fourArc i) k):ℝ)*
    (recenteredEndpoints H (fourArc i) (p (fourArc i).castSucc) k - p (fourArc i).succ k)
  have off (i : Fin 4) (hi : fourArc i ≠ 675) : r i = a i := by simp [r,a,recenteredEndpoints,hi]
  have last : r 3 = a 3 - ∑ k : Fin 4, (entry q (segmentRow 675 k):ℝ)*terminalShift k := by
    dsimp only [r,a,recenteredEndpoints]
    rw [show fourArc 3=675 from rfl,if_pos rfl,←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro k _
    simp only [Pi.sub_apply]
    ring
  change (∑ i,r i)/(rowWeight q:ℝ) = (∑ i,a i)/(rowWeight q:ℝ)-terminalShiftAction q
  rw [Fin.sum_univ_four,Fin.sum_univ_four,off 0 (by decide),off 1 (by decide),off 2 (by decide),last]
  unfold terminalShiftAction
  ring

theorem four_increment_recentered (H : SegmentEndpoints) (x y : NodeArray) (q : Row) :
    fourJumpAction (recenteredEndpoints H) y q-fourJumpAction (recenteredEndpoints H) x q =
    fourJumpAction H y q-fourJumpAction H x q := by
  rw [four_action_recentered,four_action_recentered]
  abel

#print axioms recentered_system_iff
#print axioms four_action_recentered
#print axioms four_increment_recentered
end HopfSpec.MixedReport
