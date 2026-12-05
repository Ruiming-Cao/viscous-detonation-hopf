import Round2uBatch1135P0
import Round2uBatch1135P1
import Round2uBatch1135P2
import Round2uBatch1135P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1135S0N1536 : Budget r1135Packed 1135 r1135Den 0 1536 520 := @join r1135Packed 1135 r1135Den 0 768 768 48 472 r1135Part0 r1135Part1
private theorem r1135S1536N1172 : Budget r1135Packed 1135 r1135Den 1536 1172 800 := @join r1135Packed 1135 r1135Den 1536 768 404 775 25 r1135Part2 r1135Part3
private theorem r1135S0N2708 : Budget r1135Packed 1135 r1135Den 0 2708 1320 := @join r1135Packed 1135 r1135Den 0 1536 1172 520 800 r1135S0N1536 r1135S1536N1172
theorem r1135 : (∑ j : Row, |coeff 1135 j|) ≤ 8/10^11 :=
  close_row 1135 (p:=r1135Packed) (d:=r1135Den) (b:=1320) r1135Bits r1135Scale (by decide) r1135S0N2708
#print axioms r1135
end HopfSpec.MixedReport.FrozenRows.RowBatch
