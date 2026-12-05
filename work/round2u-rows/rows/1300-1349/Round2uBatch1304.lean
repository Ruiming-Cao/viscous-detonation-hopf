import Round2uBatch1304P0
import Round2uBatch1304P1
import Round2uBatch1304P2
import Round2uBatch1304P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1304S0N1536 : Budget r1304Packed 1304 r1304Den 0 1536 287 := @join r1304Packed 1304 r1304Den 0 768 768 48 239 r1304Part0 r1304Part1
private theorem r1304S1536N1172 : Budget r1304Packed 1304 r1304Den 1536 1172 639 := @join r1304Packed 1304 r1304Den 1536 768 404 614 25 r1304Part2 r1304Part3
private theorem r1304S0N2708 : Budget r1304Packed 1304 r1304Den 0 2708 926 := @join r1304Packed 1304 r1304Den 0 1536 1172 287 639 r1304S0N1536 r1304S1536N1172
theorem r1304 : (∑ j : Row, |coeff 1304 j|) ≤ 8/10^11 :=
  close_row 1304 (p:=r1304Packed) (d:=r1304Den) (b:=926) r1304Bits r1304Scale (by decide) r1304S0N2708
#print axioms r1304
end HopfSpec.MixedReport.FrozenRows.RowBatch
