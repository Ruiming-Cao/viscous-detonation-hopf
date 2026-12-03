import Round2pSplit
import Round2lFull

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch
open scoped BigOperators

private def oneJump (H : SegmentEndpoints) (p : NodeArray) (i : Fin 676) : ProfilePoint :=
  H i (p i.castSucc) - p i.succ

private theorem segment_inj {i i' : Fin 676} {k k' : Fin 4} :
    segmentRow i k = segmentRow i' k' ↔ i = i' ∧ k = k' := by
  constructor
  · intro h
    have e := congrArg Fin.val h
    change 2+4*i.val+k.val = 2+4*i'.val+k'.val at e
    constructor <;> apply Fin.ext <;> omega
  · rintro ⟨rfl,rfl⟩; rfl

private theorem jumpExpansion (H : SegmentEndpoints) (z : RowArray) (r : Row) :
    jumpRowsOnly H z r =
      ∑ i, ∑ k, if segmentRow i k = r then oneJump H (nodes z) i k else 0 := by
  by_cases h : 2 ≤ r.val ∧ r.val < 2706
  · let i : Fin 676 := ⟨(r.val-2)/4,by omega⟩
    let k : Fin 4 := ⟨(r.val-2)%4,by omega⟩
    have eqn : segmentRow i k = r := by apply Fin.ext; dsimp [segmentRow,i,k]; omega
    simp only [jumpRowsOnly,dif_pos h]
    change oneJump H (nodes z) i k = _
    conv_rhs => rw [←eqn]
    simp [segment_inj,ite_and]
  · have no (i : Fin 676) (k : Fin 4) : segmentRow i k ≠ r := by
      intro eqn; apply h
      rw [←eqn]; dsimp [segmentRow]; constructor <;> omega
    simp [jumpRowsOnly,h,no]

private def term (H : SegmentEndpoints) (p : NodeArray) (q : Row) (i : Fin 676) : ℝ :=
  ∑ k : Fin 4, (entry q (segmentRow i k):ℝ)*oneJump H p i k

private theorem apply_jumps (H : SegmentEndpoints) (z : RowArray) (q : Row) :
    frozenMap (jumpRowsOnly H z) q = (∑ i, term H (nodes z) q i)/(rowWeight q:ℝ) := by
  simp only [frozenMap,ContinuousLinearMap.coe_pi',ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.sum_apply,ContinuousLinearMap.proj_apply,smul_eq_mul,
    div_eq_inv_mul,jumpExpansion,Finset.mul_sum,mul_ite,mul_zero]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  simp [term,Finset.mul_sum]

def fourArc (j : Fin 4) : Fin 676 := ⟨672+j.val,by omega⟩

/-- Four physical jumps, in frozen row order, divided by the output radius. -/
def fourJumpAction (H : SegmentEndpoints) (p : NodeArray) (q : Row) : ℝ :=
  (∑ j : Fin 4, ∑ k : Fin 4, (entry q (segmentRow (fourArc j) k):ℝ)*
    (H (fourArc j) (p (fourArc j).castSucc) k-p (fourArc j).succ k))/(rowWeight q:ℝ)

theorem jumpRemainder_four (H : SegmentEndpoints) (z : RowArray)
    (agree : ∀ i : Fin 676, i.val < 672 →
      H i (nodes z i.castSucc) = endpoint (nodes z i.castSucc)) (q : Row) :
    jumpRemainder H z 208 q = fourJumpAction H (nodes z) q := by
  let p := nodes z
  let f := term H p q
  have fst (i : Fin 352) : f (i.castAdd 324) =
      ∑ k, (entry q (sourceRow i k):ℝ)*firstJumps (fun _ => endpoint) p i k := by
    unfold f term oneJump; rw [agree _ (by change i.val<672; omega)]
    rfl
  have mid (i : Fin 64) : f ((i.castAdd 260).natAdd 352) =
      ∑ k, (entry q (TransitionBudget.source (by decide) i k):ℝ)*
        TransitionMatching.jumps (fun _ => endpoint) p i k := by
    unfold f term oneJump; rw [agree _ (by change 352+i.val<672; omega)]
    apply Finset.sum_congr rfl
    intro k _
    have row : segmentRow ((i.castAdd 260).natAdd 352) k=TransitionBudget.source (by decide) i k := by
      apply Fin.ext; change 2+4*(352+i.val)+k.val=1410+4*i.val+k.val; omega
    have dst : ((i.castAdd 260).natAdd 352).succ=TransitionMatching.dst i := by
      apply Fin.ext; change 352+i.val+1=352+(i.val+1); omega
    rw [row]; simp only [TransitionMatching.jumps,Pi.sub_apply,dst]; rfl
  have tail (i : Fin 256) : f (((i.castAdd 4).natAdd 64).natAdd 352) =
      ∑ k, (entry q (QuadraticDirect.source i k):ℝ)*tailJumps endpoint p i k := by
    unfold f term oneJump; rw [agree _ (by change 352+(64+i.val)<672; omega)]
    apply Finset.sum_congr rfl
    intro k _
    have ix : (((i.castAdd 4).natAdd 64).natAdd 352).castSucc=src i := by
      apply Fin.ext; change 352+(64+i.val)=416+i.val; omega
    have iy : (((i.castAdd 4).natAdd 64).natAdd 352).succ=dst i := by
      apply Fin.ext; change 352+(64+i.val)+1=417+i.val; omega
    have row : segmentRow (((i.castAdd 4).natAdd 64).natAdd 352) k=QuadraticDirect.source i k := by
      apply Fin.ext; change 2+4*(352+(64+i.val))+k.val=1666+4*i.val+k.val; omega
    simp only [row,ix,iy,tailJumps,Pi.sub_apply]; rfl
  have endIdx (j : Fin 4) : ((j.natAdd 256).natAdd 64).natAdd 352=fourArc j := by
    apply Fin.ext; change 352+(64+(256+j.val))=672+j.val; omega
  change frozenMap (jumpRowsOnly H z) q - partialJumps 208 p q / (rowWeight q:ℝ) = _
  rw [apply_jumps,all_jumps]
  change (∑ i, f i)/(rowWeight q:ℝ)-prefixJumps endpoint p q/(rowWeight q:ℝ)=_
  rw [Fin.sum_univ_add (a:=352) (b:=324),Fin.sum_univ_add (a:=64) (b:=260),
    Fin.sum_univ_add (a:=256) (b:=4)]
  simp only [fst,mid,tail,endIdx,prefixJumps,oldPart,TransitionMatching.prefixJumps,
    FrozenMatching.weightedJumps,TransitionMatching.weightedJumps,weighted,Pi.add_apply,
    firstTransfer_apply,TransitionMatching.transfer_apply,PhysicalMatching.transfer_apply]
  change (_ / _ - _ / _) = (∑ j, f (fourArc j)) / _
  ring

#print axioms jumpRemainder_four
end HopfSpec.MixedReport
