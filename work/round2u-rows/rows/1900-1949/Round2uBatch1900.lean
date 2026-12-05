import Round2uBatch1900P0
import Round2uBatch1900P1
import Round2uBatch1900P2
import Round2uBatch1900P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1900S0N1536 : Budget r1900Packed 1900 r1900Den 0 1536 96 := @join r1900Packed 1900 r1900Den 0 768 768 48 48 r1900Part0 r1900Part1
private theorem r1900S1536N1172 : Budget r1900Packed 1900 r1900Den 1536 1172 298 := @join r1900Packed 1900 r1900Den 1536 768 404 273 25 r1900Part2 r1900Part3
private theorem r1900S0N2708 : Budget r1900Packed 1900 r1900Den 0 2708 394 := @join r1900Packed 1900 r1900Den 0 1536 1172 96 298 r1900S0N1536 r1900S1536N1172
theorem r1900 : (∑ j : Row, |coeff 1900 j|) ≤ 8/10^11 :=
  close_row 1900 (p:=r1900Packed) (d:=r1900Den) (b:=394) r1900Bits r1900Scale (by decide) r1900S0N2708
#print axioms r1900
end HopfSpec.MixedReport.FrozenRows.RowBatch
