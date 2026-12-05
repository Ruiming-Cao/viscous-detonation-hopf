import Round2uBatch2253P0
import Round2uBatch2253P1
import Round2uBatch2253P2
import Round2uBatch2253P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2253S0N1536 : Budget r2253Packed 2253 r2253Den 0 1536 96 := @join r2253Packed 2253 r2253Den 0 768 768 48 48 r2253Part0 r2253Part1
private theorem r2253S1536N1172 : Budget r2253Packed 2253 r2253Den 1536 1172 204 := @join r2253Packed 2253 r2253Den 1536 768 404 150 54 r2253Part2 r2253Part3
private theorem r2253S0N2708 : Budget r2253Packed 2253 r2253Den 0 2708 300 := @join r2253Packed 2253 r2253Den 0 1536 1172 96 204 r2253S0N1536 r2253S1536N1172
theorem r2253 : (∑ j : Row, |coeff 2253 j|) ≤ 8/10^11 :=
  close_row 2253 (p:=r2253Packed) (d:=r2253Den) (b:=300) r2253Bits r2253Scale (by decide) r2253S0N2708
#print axioms r2253
end HopfSpec.MixedReport.FrozenRows.RowBatch
