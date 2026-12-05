import Round2uBatch1050P0
import Round2uBatch1050P1
import Round2uBatch1050P2
import Round2uBatch1050P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1050S0N1536 : Budget r1050Packed 1050 r1050Den 0 1536 1640 := @join r1050Packed 1050 r1050Den 0 768 768 48 1592 r1050Part0 r1050Part1
private theorem r1050S1536N1172 : Budget r1050Packed 1050 r1050Den 1536 1172 2357 := @join r1050Packed 1050 r1050Den 1536 768 404 2332 25 r1050Part2 r1050Part3
private theorem r1050S0N2708 : Budget r1050Packed 1050 r1050Den 0 2708 3997 := @join r1050Packed 1050 r1050Den 0 1536 1172 1640 2357 r1050S0N1536 r1050S1536N1172
theorem r1050 : (∑ j : Row, |coeff 1050 j|) ≤ 8/10^11 :=
  close_row 1050 (p:=r1050Packed) (d:=r1050Den) (b:=3997) r1050Bits r1050Scale (by decide) r1050S0N2708
#print axioms r1050
end HopfSpec.MixedReport.FrozenRows.RowBatch
