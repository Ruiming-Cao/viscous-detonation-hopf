import Round2uBatch1844P0
import Round2uBatch1844P1
import Round2uBatch1844P2
import Round2uBatch1844P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1844S0N1536 : Budget r1844Packed 1844 r1844Den 0 1536 96 := @join r1844Packed 1844 r1844Den 0 768 768 48 48 r1844Part0 r1844Part1
private theorem r1844S1536N1172 : Budget r1844Packed 1844 r1844Den 1536 1172 382 := @join r1844Packed 1844 r1844Den 1536 768 404 357 25 r1844Part2 r1844Part3
private theorem r1844S0N2708 : Budget r1844Packed 1844 r1844Den 0 2708 478 := @join r1844Packed 1844 r1844Den 0 1536 1172 96 382 r1844S0N1536 r1844S1536N1172
theorem r1844 : (∑ j : Row, |coeff 1844 j|) ≤ 8/10^11 :=
  close_row 1844 (p:=r1844Packed) (d:=r1844Den) (b:=478) r1844Bits r1844Scale (by decide) r1844S0N2708
#print axioms r1844
end HopfSpec.MixedReport.FrozenRows.RowBatch
