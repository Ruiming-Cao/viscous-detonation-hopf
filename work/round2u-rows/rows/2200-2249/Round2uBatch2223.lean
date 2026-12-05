import Round2uBatch2223P0
import Round2uBatch2223P1
import Round2uBatch2223P2
import Round2uBatch2223P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2223S0N1536 : Budget r2223Packed 2223 r2223Den 0 1536 96 := @join r2223Packed 2223 r2223Den 0 768 768 48 48 r2223Part0 r2223Part1
private theorem r2223S1536N1172 : Budget r2223Packed 2223 r2223Den 1536 1172 161 := @join r2223Packed 2223 r2223Den 1536 768 404 134 27 r2223Part2 r2223Part3
private theorem r2223S0N2708 : Budget r2223Packed 2223 r2223Den 0 2708 257 := @join r2223Packed 2223 r2223Den 0 1536 1172 96 161 r2223S0N1536 r2223S1536N1172
theorem r2223 : (∑ j : Row, |coeff 2223 j|) ≤ 8/10^11 :=
  close_row 2223 (p:=r2223Packed) (d:=r2223Den) (b:=257) r2223Bits r2223Scale (by decide) r2223S0N2708
#print axioms r2223
end HopfSpec.MixedReport.FrozenRows.RowBatch
