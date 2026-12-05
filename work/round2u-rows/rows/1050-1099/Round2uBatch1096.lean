import Round2uBatch1096P0
import Round2uBatch1096P1
import Round2uBatch1096P2
import Round2uBatch1096P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1096S0N1536 : Budget r1096Packed 1096 r1096Den 0 1536 417 := @join r1096Packed 1096 r1096Den 0 768 768 48 369 r1096Part0 r1096Part1
private theorem r1096S1536N1172 : Budget r1096Packed 1096 r1096Den 1536 1172 627 := @join r1096Packed 1096 r1096Den 1536 768 404 602 25 r1096Part2 r1096Part3
private theorem r1096S0N2708 : Budget r1096Packed 1096 r1096Den 0 2708 1044 := @join r1096Packed 1096 r1096Den 0 1536 1172 417 627 r1096S0N1536 r1096S1536N1172
theorem r1096 : (∑ j : Row, |coeff 1096 j|) ≤ 8/10^11 :=
  close_row 1096 (p:=r1096Packed) (d:=r1096Den) (b:=1044) r1096Bits r1096Scale (by decide) r1096S0N2708
#print axioms r1096
end HopfSpec.MixedReport.FrozenRows.RowBatch
