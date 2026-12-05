import Round2uBatch1431P0
import Round2uBatch1431P1
import Round2uBatch1431P2
import Round2uBatch1431P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1431S0N1536 : Budget r1431Packed 1431 r1431Den 0 1536 243 := @join r1431Packed 1431 r1431Den 0 768 768 48 195 r1431Part0 r1431Part1
private theorem r1431S1536N1172 : Budget r1431Packed 1431 r1431Den 1536 1172 852 := @join r1431Packed 1431 r1431Den 1536 768 404 827 25 r1431Part2 r1431Part3
private theorem r1431S0N2708 : Budget r1431Packed 1431 r1431Den 0 2708 1095 := @join r1431Packed 1431 r1431Den 0 1536 1172 243 852 r1431S0N1536 r1431S1536N1172
theorem r1431 : (∑ j : Row, |coeff 1431 j|) ≤ 8/10^11 :=
  close_row 1431 (p:=r1431Packed) (d:=r1431Den) (b:=1095) r1431Bits r1431Scale (by decide) r1431S0N2708
#print axioms r1431
end HopfSpec.MixedReport.FrozenRows.RowBatch
