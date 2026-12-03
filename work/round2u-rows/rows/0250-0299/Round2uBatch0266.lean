import Round2uBatch0266P0
import Round2uBatch0266P1
import Round2uBatch0266P2
import Round2uBatch0266P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0266S0N1536 : Budget r0266Packed 266 r0266Den 0 1536 3871 := @join r0266Packed 266 r0266Den 0 768 768 1546 2325 r0266Part0 r0266Part1
private theorem r0266S1536N1172 : Budget r0266Packed 266 r0266Den 1536 1172 2254 := @join r0266Packed 266 r0266Den 1536 768 404 2229 25 r0266Part2 r0266Part3
private theorem r0266S0N2708 : Budget r0266Packed 266 r0266Den 0 2708 6125 := @join r0266Packed 266 r0266Den 0 1536 1172 3871 2254 r0266S0N1536 r0266S1536N1172
theorem r0266 : (∑ j : Row, |coeff 266 j|) ≤ 8/10^11 :=
  close_row 266 (p:=r0266Packed) (d:=r0266Den) (b:=6125) r0266Bits r0266Scale (by decide) r0266S0N2708
#print axioms r0266
end HopfSpec.MixedReport.FrozenRows.RowBatch
