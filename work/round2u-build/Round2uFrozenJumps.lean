import Round2uFrozenCoeff
import Round2qMatrixNorm

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows
open PhysicalMatching FrozenMatching LeftArc.WeightedBatch LeftFrame
open private finalTransfer in fourTrial

def mat (i : Fin 676) : Matrix (Fin 4) (Fin 4) ℝ := fun k c => (block i k c : ℝ)
def jump (q : Row) (p : NodeArray) (i : Fin 676) : ℝ :=
  ∑ k, (entry q (segmentRow i k):ℝ)*((mat i).mulVec (p i.castSucc) k-p i.succ k)

private theorem mat_head (i : Fin 352) : mat (i.castAdd 324)=MatchingTrialBlocks.block i := by
  ext k c
  unfold mat block
  rw [dif_pos (show (i.castAdd 324).val<352 from i.isLt)]
  rfl

private theorem mat_tail (i : Fin 324) : mat (i.natAdd 352)=TransitionNodes.block i := by
  ext k c
  unfold mat block
  rw [dif_neg (show ¬(i.natAdd 352).val<352 by change ¬352+i.val<352; omega)]
  have e : (⟨(i.natAdd 352).val-352,by omega⟩ : Fin 324)=i := by apply Fin.ext; change 352+i.val-352=i.val; omega
  rw [e]; rfl

theorem full_jumps (q : Row) (d : RowArray) :
    scaledTrial 208 d q + fourTrial d q = (∑ i, jump q (displacement d) i)/(rowWeight q:ℝ) := by
  let p:=displacement d
  have fst (i : Fin 352) : jump q p (i.castAdd 324)=
      ∑ k, (entry q (sourceRow i k):ℝ)*FrozenMatching.trialAction p i k := by
    unfold jump FrozenMatching.trialAction
    rw [mat_head]; rfl
  have mid (i : Fin 64) : jump q p ((i.castAdd 260).natAdd 352)=
      ∑ k, (entry q (TransitionBudget.source (by decide) i k):ℝ)*TransitionMatching.trialAction p i k := by
    unfold jump TransitionMatching.trialAction
    rw [mat_tail]
    apply Finset.sum_congr rfl; intro k _
    have rr : segmentRow ((i.castAdd 260).natAdd 352) k=TransitionBudget.source (by decide) i k := by
      apply Fin.ext; change 2+4*(352+i.val)+k.val=1410+4*i.val+k.val; omega
    have dst : ((i.castAdd 260).natAdd 352).succ=TransitionMatching.dst i := by
      apply Fin.ext; change 352+i.val+1=352+(i.val+1); omega
    rw [rr,dst]; rfl
  have tail (i : Fin 256) : jump q p (((i.castAdd 4).natAdd 64).natAdd 352)=
      ∑ k, (entry q (QuadraticDirect.source i k):ℝ)*PhysicalMatching.trial p i k := by
    unfold jump PhysicalMatching.trial
    rw [mat_tail]
    apply Finset.sum_congr rfl; intro k _
    have ix : (((i.castAdd 4).natAdd 64).natAdd 352).castSucc=PhysicalMatching.src i := by
      apply Fin.ext; change 352+(64+i.val)=416+i.val; omega
    have iy : (((i.castAdd 4).natAdd 64).natAdd 352).succ=PhysicalMatching.dst i := by
      apply Fin.ext; change 352+(64+i.val)+1=417+i.val; omega
    have rr : segmentRow (((i.castAdd 4).natAdd 64).natAdd 352) k=QuadraticDirect.source i k := by
      apply Fin.ext; change 2+4*(352+(64+i.val))+k.val=1666+4*i.val+k.val; omega
    rw [rr,ix,iy]; rfl
  have endIdx (i : Fin 4) : ((i.natAdd 256).natAdd 64).natAdd 352=fourArc i := by
    apply Fin.ext; change 352+(64+(256+i.val))=672+i.val; omega
  have last (i : Fin 4) : jump q p (((i.natAdd 256).natAdd 64).natAdd 352)=
      ∑ k, (entry q (segmentRow (fourArc i) k):ℝ)*
        (((finalBlock i).mulVec (p (fourArc i).castSucc)-p (fourArc i).succ) k) := by
    unfold jump; rw [mat_tail,endIdx]
    have b : (i.natAdd 256).natAdd 64 = (⟨320+i.val,by omega⟩:Fin 324) := by
      apply Fin.ext; change 64+(256+i.val)=320+i.val; omega
    rw [b]; rfl
  change partialTrial 208 p q / (rowWeight q:ℝ)+ _ = (∑ i, jump q p i)/_
  rw [all_trial,Fin.sum_univ_add (a:=352) (b:=324),Fin.sum_univ_add (a:=64) (b:=260),
      Fin.sum_univ_add (a:=256) (b:=4)]
  simp only [fst,mid,tail,last,PhysicalMatching.prefixTrial,TransitionMatching.prefixTrial,
    Pi.add_apply,firstTransfer_apply,TransitionMatching.transfer_apply,PhysicalMatching.transfer_apply,
    fourTrial,finalTransfer]
  dsimp only [p]; ring

#print axioms full_jumps
end HopfSpec.MixedReport.FrozenRows
