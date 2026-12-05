import Round2uBatch1269P0
import Round2uBatch1269P1
import Round2uBatch1269P2
import Round2uBatch1269P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1269S0N1536 : Budget r1269Packed 1269 r1269Den 0 1536 622 := @join r1269Packed 1269 r1269Den 0 768 768 48 574 r1269Part0 r1269Part1
private theorem r1269S1536N1172 : Budget r1269Packed 1269 r1269Den 1536 1172 1337 := @join r1269Packed 1269 r1269Den 1536 768 404 1312 25 r1269Part2 r1269Part3
private theorem r1269S0N2708 : Budget r1269Packed 1269 r1269Den 0 2708 1959 := @join r1269Packed 1269 r1269Den 0 1536 1172 622 1337 r1269S0N1536 r1269S1536N1172
theorem r1269 : (∑ j : Row, |coeff 1269 j|) ≤ 8/10^11 :=
  close_row 1269 (p:=r1269Packed) (d:=r1269Den) (b:=1959) r1269Bits r1269Scale (by decide) r1269S0N2708
#print axioms r1269
end HopfSpec.MixedReport.FrozenRows.RowBatch
