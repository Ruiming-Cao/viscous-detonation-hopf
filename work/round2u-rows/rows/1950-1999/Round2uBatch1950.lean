import Round2uBatch1950P0
import Round2uBatch1950P1
import Round2uBatch1950P2
import Round2uBatch1950P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1950S0N1536 : Budget r1950Packed 1950 r1950Den 0 1536 96 := @join r1950Packed 1950 r1950Den 0 768 768 48 48 r1950Part0 r1950Part1
private theorem r1950S1536N1172 : Budget r1950Packed 1950 r1950Den 1536 1172 951 := @join r1950Packed 1950 r1950Den 1536 768 404 926 25 r1950Part2 r1950Part3
private theorem r1950S0N2708 : Budget r1950Packed 1950 r1950Den 0 2708 1047 := @join r1950Packed 1950 r1950Den 0 1536 1172 96 951 r1950S0N1536 r1950S1536N1172
theorem r1950 : (∑ j : Row, |coeff 1950 j|) ≤ 8/10^11 :=
  close_row 1950 (p:=r1950Packed) (d:=r1950Den) (b:=1047) r1950Bits r1950Scale (by decide) r1950S0N2708
#print axioms r1950
end HopfSpec.MixedReport.FrozenRows.RowBatch
