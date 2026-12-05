import Round2uBatch2050P0
import Round2uBatch2050P1
import Round2uBatch2050P2
import Round2uBatch2050P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2050S0N1536 : Budget r2050Packed 2050 r2050Den 0 1536 96 := @join r2050Packed 2050 r2050Den 0 768 768 48 48 r2050Part0 r2050Part1
private theorem r2050S1536N1172 : Budget r2050Packed 2050 r2050Den 1536 1172 585 := @join r2050Packed 2050 r2050Den 1536 768 404 558 27 r2050Part2 r2050Part3
private theorem r2050S0N2708 : Budget r2050Packed 2050 r2050Den 0 2708 681 := @join r2050Packed 2050 r2050Den 0 1536 1172 96 585 r2050S0N1536 r2050S1536N1172
theorem r2050 : (∑ j : Row, |coeff 2050 j|) ≤ 8/10^11 :=
  close_row 2050 (p:=r2050Packed) (d:=r2050Den) (b:=681) r2050Bits r2050Scale (by decide) r2050S0N2708
#print axioms r2050
end HopfSpec.MixedReport.FrozenRows.RowBatch
