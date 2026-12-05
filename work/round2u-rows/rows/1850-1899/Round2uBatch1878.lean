import Round2uBatch1878P0
import Round2uBatch1878P1
import Round2uBatch1878P2
import Round2uBatch1878P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1878S0N1536 : Budget r1878Packed 1878 r1878Den 0 1536 96 := @join r1878Packed 1878 r1878Den 0 768 768 48 48 r1878Part0 r1878Part1
private theorem r1878S1536N1172 : Budget r1878Packed 1878 r1878Den 1536 1172 1216 := @join r1878Packed 1878 r1878Den 1536 768 404 1191 25 r1878Part2 r1878Part3
private theorem r1878S0N2708 : Budget r1878Packed 1878 r1878Den 0 2708 1312 := @join r1878Packed 1878 r1878Den 0 1536 1172 96 1216 r1878S0N1536 r1878S1536N1172
theorem r1878 : (∑ j : Row, |coeff 1878 j|) ≤ 8/10^11 :=
  close_row 1878 (p:=r1878Packed) (d:=r1878Den) (b:=1312) r1878Bits r1878Scale (by decide) r1878S0N2708
#print axioms r1878
end HopfSpec.MixedReport.FrozenRows.RowBatch
