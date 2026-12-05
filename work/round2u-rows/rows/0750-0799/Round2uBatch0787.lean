import Round2uBatch0787P0
import Round2uBatch0787P1
import Round2uBatch0787P2
import Round2uBatch0787P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0787S0N1536 : Budget r0787Packed 787 r0787Den 0 1536 841 := @join r0787Packed 787 r0787Den 0 768 768 49 792 r0787Part0 r0787Part1
private theorem r0787S1536N1172 : Budget r0787Packed 787 r0787Den 1536 1172 764 := @join r0787Packed 787 r0787Den 1536 768 404 739 25 r0787Part2 r0787Part3
private theorem r0787S0N2708 : Budget r0787Packed 787 r0787Den 0 2708 1605 := @join r0787Packed 787 r0787Den 0 1536 1172 841 764 r0787S0N1536 r0787S1536N1172
theorem r0787 : (∑ j : Row, |coeff 787 j|) ≤ 8/10^11 :=
  close_row 787 (p:=r0787Packed) (d:=r0787Den) (b:=1605) r0787Bits r0787Scale (by decide) r0787S0N2708
#print axioms r0787
end HopfSpec.MixedReport.FrozenRows.RowBatch
