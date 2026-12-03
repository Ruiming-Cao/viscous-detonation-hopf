import Round2uBatch0649P0
import Round2uBatch0649P1
import Round2uBatch0649P2
import Round2uBatch0649P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0649S0N1536 : Budget r0649Packed 649 r0649Den 0 1536 1578 := @join r0649Packed 649 r0649Den 0 768 768 254 1324 r0649Part0 r0649Part1
private theorem r0649S1536N1172 : Budget r0649Packed 649 r0649Den 1536 1172 1345 := @join r0649Packed 649 r0649Den 1536 768 404 1320 25 r0649Part2 r0649Part3
private theorem r0649S0N2708 : Budget r0649Packed 649 r0649Den 0 2708 2923 := @join r0649Packed 649 r0649Den 0 1536 1172 1578 1345 r0649S0N1536 r0649S1536N1172
theorem r0649 : (∑ j : Row, |coeff 649 j|) ≤ 8/10^11 :=
  close_row 649 (p:=r0649Packed) (d:=r0649Den) (b:=2923) r0649Bits r0649Scale (by decide) r0649S0N2708
#print axioms r0649
end HopfSpec.MixedReport.FrozenRows.RowBatch
