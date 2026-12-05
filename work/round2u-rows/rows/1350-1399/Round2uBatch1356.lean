import Round2uBatch1356P0
import Round2uBatch1356P1
import Round2uBatch1356P2
import Round2uBatch1356P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1356S0N1536 : Budget r1356Packed 1356 r1356Den 0 1536 251 := @join r1356Packed 1356 r1356Den 0 768 768 48 203 r1356Part0 r1356Part1
private theorem r1356S1536N1172 : Budget r1356Packed 1356 r1356Den 1536 1172 597 := @join r1356Packed 1356 r1356Den 1536 768 404 572 25 r1356Part2 r1356Part3
private theorem r1356S0N2708 : Budget r1356Packed 1356 r1356Den 0 2708 848 := @join r1356Packed 1356 r1356Den 0 1536 1172 251 597 r1356S0N1536 r1356S1536N1172
theorem r1356 : (∑ j : Row, |coeff 1356 j|) ≤ 8/10^11 :=
  close_row 1356 (p:=r1356Packed) (d:=r1356Den) (b:=848) r1356Bits r1356Scale (by decide) r1356S0N2708
#print axioms r1356
end HopfSpec.MixedReport.FrozenRows.RowBatch
