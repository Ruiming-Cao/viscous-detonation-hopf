import Round2uBatch1411P0
import Round2uBatch1411P1
import Round2uBatch1411P2
import Round2uBatch1411P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1411S0N1536 : Budget r1411Packed 1411 r1411Den 0 1536 253 := @join r1411Packed 1411 r1411Den 0 768 768 48 205 r1411Part0 r1411Part1
private theorem r1411S1536N1172 : Budget r1411Packed 1411 r1411Den 1536 1172 838 := @join r1411Packed 1411 r1411Den 1536 768 404 813 25 r1411Part2 r1411Part3
private theorem r1411S0N2708 : Budget r1411Packed 1411 r1411Den 0 2708 1091 := @join r1411Packed 1411 r1411Den 0 1536 1172 253 838 r1411S0N1536 r1411S1536N1172
theorem r1411 : (∑ j : Row, |coeff 1411 j|) ≤ 8/10^11 :=
  close_row 1411 (p:=r1411Packed) (d:=r1411Den) (b:=1091) r1411Bits r1411Scale (by decide) r1411S0N2708
#print axioms r1411
end HopfSpec.MixedReport.FrozenRows.RowBatch
