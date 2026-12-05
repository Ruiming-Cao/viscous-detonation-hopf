import Round2uBatch1883P0
import Round2uBatch1883P1
import Round2uBatch1883P2
import Round2uBatch1883P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1883S0N1536 : Budget r1883Packed 1883 r1883Den 0 1536 96 := @join r1883Packed 1883 r1883Den 0 768 768 48 48 r1883Part0 r1883Part1
private theorem r1883S1536N1172 : Budget r1883Packed 1883 r1883Den 1536 1172 434 := @join r1883Packed 1883 r1883Den 1536 768 404 409 25 r1883Part2 r1883Part3
private theorem r1883S0N2708 : Budget r1883Packed 1883 r1883Den 0 2708 530 := @join r1883Packed 1883 r1883Den 0 1536 1172 96 434 r1883S0N1536 r1883S1536N1172
theorem r1883 : (∑ j : Row, |coeff 1883 j|) ≤ 8/10^11 :=
  close_row 1883 (p:=r1883Packed) (d:=r1883Den) (b:=530) r1883Bits r1883Scale (by decide) r1883S0N2708
#print axioms r1883
end HopfSpec.MixedReport.FrozenRows.RowBatch
