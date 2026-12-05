import Round2uBatch2037P0
import Round2uBatch2037P1
import Round2uBatch2037P2
import Round2uBatch2037P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2037S0N1536 : Budget r2037Packed 2037 r2037Den 0 1536 96 := @join r2037Packed 2037 r2037Den 0 768 768 48 48 r2037Part0 r2037Part1
private theorem r2037S1536N1172 : Budget r2037Packed 2037 r2037Den 1536 1172 400 := @join r2037Packed 2037 r2037Den 1536 768 404 375 25 r2037Part2 r2037Part3
private theorem r2037S0N2708 : Budget r2037Packed 2037 r2037Den 0 2708 496 := @join r2037Packed 2037 r2037Den 0 1536 1172 96 400 r2037S0N1536 r2037S1536N1172
theorem r2037 : (∑ j : Row, |coeff 2037 j|) ≤ 8/10^11 :=
  close_row 2037 (p:=r2037Packed) (d:=r2037Den) (b:=496) r2037Bits r2037Scale (by decide) r2037S0N2708
#print axioms r2037
end HopfSpec.MixedReport.FrozenRows.RowBatch
