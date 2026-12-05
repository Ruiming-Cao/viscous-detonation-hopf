import Round2uBatch2674P0
import Round2uBatch2674P1
import Round2uBatch2674P2
import Round2uBatch2674P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2674S0N1536 : Budget r2674Packed 2674 r2674Den 0 1536 96 := @join r2674Packed 2674 r2674Den 0 768 768 48 48 r2674Part0 r2674Part1
private theorem r2674S1536N1172 : Budget r2674Packed 2674 r2674Den 1536 1172 2317 := @join r2674Packed 2674 r2674Den 1536 768 404 48 2269 r2674Part2 r2674Part3
private theorem r2674S0N2708 : Budget r2674Packed 2674 r2674Den 0 2708 2413 := @join r2674Packed 2674 r2674Den 0 1536 1172 96 2317 r2674S0N1536 r2674S1536N1172
theorem r2674 : (∑ j : Row, |coeff 2674 j|) ≤ 8/10^11 :=
  close_row 2674 (p:=r2674Packed) (d:=r2674Den) (b:=2413) r2674Bits r2674Scale (by decide) r2674S0N2708
#print axioms r2674
end HopfSpec.MixedReport.FrozenRows.RowBatch
