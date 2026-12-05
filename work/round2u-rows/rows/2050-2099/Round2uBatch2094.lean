import Round2uBatch2094P0
import Round2uBatch2094P1
import Round2uBatch2094P2
import Round2uBatch2094P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2094S0N1536 : Budget r2094Packed 2094 r2094Den 0 1536 96 := @join r2094Packed 2094 r2094Den 0 768 768 48 48 r2094Part0 r2094Part1
private theorem r2094S1536N1172 : Budget r2094Packed 2094 r2094Den 1536 1172 459 := @join r2094Packed 2094 r2094Den 1536 768 404 433 26 r2094Part2 r2094Part3
private theorem r2094S0N2708 : Budget r2094Packed 2094 r2094Den 0 2708 555 := @join r2094Packed 2094 r2094Den 0 1536 1172 96 459 r2094S0N1536 r2094S1536N1172
theorem r2094 : (∑ j : Row, |coeff 2094 j|) ≤ 8/10^11 :=
  close_row 2094 (p:=r2094Packed) (d:=r2094Den) (b:=555) r2094Bits r2094Scale (by decide) r2094S0N2708
#print axioms r2094
end HopfSpec.MixedReport.FrozenRows.RowBatch
