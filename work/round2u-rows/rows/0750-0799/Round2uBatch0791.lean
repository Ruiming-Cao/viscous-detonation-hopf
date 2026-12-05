import Round2uBatch0791P0
import Round2uBatch0791P1
import Round2uBatch0791P2
import Round2uBatch0791P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0791S0N1536 : Budget r0791Packed 791 r0791Den 0 1536 853 := @join r0791Packed 791 r0791Den 0 768 768 48 805 r0791Part0 r0791Part1
private theorem r0791S1536N1172 : Budget r0791Packed 791 r0791Den 1536 1172 789 := @join r0791Packed 791 r0791Den 1536 768 404 764 25 r0791Part2 r0791Part3
private theorem r0791S0N2708 : Budget r0791Packed 791 r0791Den 0 2708 1642 := @join r0791Packed 791 r0791Den 0 1536 1172 853 789 r0791S0N1536 r0791S1536N1172
theorem r0791 : (∑ j : Row, |coeff 791 j|) ≤ 8/10^11 :=
  close_row 791 (p:=r0791Packed) (d:=r0791Den) (b:=1642) r0791Bits r0791Scale (by decide) r0791S0N2708
#print axioms r0791
end HopfSpec.MixedReport.FrozenRows.RowBatch
