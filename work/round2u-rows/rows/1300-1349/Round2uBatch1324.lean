import Round2uBatch1324P0
import Round2uBatch1324P1
import Round2uBatch1324P2
import Round2uBatch1324P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1324S0N1536 : Budget r1324Packed 1324 r1324Den 0 1536 274 := @join r1324Packed 1324 r1324Den 0 768 768 48 226 r1324Part0 r1324Part1
private theorem r1324S1536N1172 : Budget r1324Packed 1324 r1324Den 1536 1172 589 := @join r1324Packed 1324 r1324Den 1536 768 404 564 25 r1324Part2 r1324Part3
private theorem r1324S0N2708 : Budget r1324Packed 1324 r1324Den 0 2708 863 := @join r1324Packed 1324 r1324Den 0 1536 1172 274 589 r1324S0N1536 r1324S1536N1172
theorem r1324 : (∑ j : Row, |coeff 1324 j|) ≤ 8/10^11 :=
  close_row 1324 (p:=r1324Packed) (d:=r1324Den) (b:=863) r1324Bits r1324Scale (by decide) r1324S0N2708
#print axioms r1324
end HopfSpec.MixedReport.FrozenRows.RowBatch
