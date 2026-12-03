import Round2qTrial

open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch FrozenMatching LeftFrame

def node (j : Row) : Fin 677 := ⟨j.val/4,by omega⟩
def axis (j : Row) : Fin 4 := ⟨j.val%4,by omega⟩

def block (i : Fin 676) (k c : Fin 4) : ℚ :=
  if hi : i.val < 352 then MatchingTrialBlocks.entry ⟨i.val,hi⟩ k c
  else TransitionNodes.rawBlock ⟨i.val-352,by omega⟩ k c

def srcCoeff (q : Row) (i : Fin 676) (c : Fin 4) : ℚ :=
  ∑ k : Fin 4, entry q (segmentRow i k) * block i k c

def right (q : Row) (n : Fin 677) (c : Fin 4) : ℚ :=
  (if n=672 ∧ c=0 then entry q 2706 else 0) +
  (if n=676 ∧ (c=2 ∨ c=3) then entry q 2707 else 0)

def left (q : Row) (n : Fin 677) (c : Fin 4) : ℚ :=
  if n=0 then entry q 0*frozenLeftCoeff 0 c + entry q 1*frozenLeftCoeff 1 c else 0

def col (q : Row) (n : Fin 677) (c : Fin 4) : ℚ :=
  (if hi : n.val<676 then srcCoeff q ⟨n.val,hi⟩ c else 0) -
  (if hi : 0<n.val then entry q (segmentRow ⟨n.val-1, by omega⟩ c) else 0) +
  right q n c + left q n c

def coeff (q j : Row) : ℚ :=
  (if q=j then 1 else 0) - col q (node j) (axis j) * nodeWeight (node j) / rowWeight q

end HopfSpec.MixedReport.FrozenRows
