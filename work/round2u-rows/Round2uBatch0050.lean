import Round2uBatch0050P0
import Round2uBatch0050P1
import Round2uBatch0050P2
import Round2uBatch0050P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0050S0N1536 : Budget r0050Packed 50 r0050Den 0 1536 4391 := @join r0050Packed 50 r0050Den 0 768 768 2179 2212 r0050Part0 r0050Part1
private theorem r0050S1536N1172 : Budget r0050Packed 50 r0050Den 1536 1172 2301 := @join r0050Packed 50 r0050Den 1536 768 404 2275 26 r0050Part2 r0050Part3
private theorem r0050S0N2708 : Budget r0050Packed 50 r0050Den 0 2708 6692 := @join r0050Packed 50 r0050Den 0 1536 1172 4391 2301 r0050S0N1536 r0050S1536N1172
theorem r0050 : (∑ j : Row, |coeff 50 j|) ≤ 8/10^11 :=
  close_row 50 (p:=r0050Packed) (d:=r0050Den) (b:=6692) r0050Bits r0050Scale (by decide) r0050S0N2708
#print axioms r0050
end HopfSpec.MixedReport.FrozenRows.RowBatch
