import Round2uBatch1223P0
import Round2uBatch1223P1
import Round2uBatch1223P2
import Round2uBatch1223P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1223S0N1536 : Budget r1223Packed 1223 r1223Den 0 1536 464 := @join r1223Packed 1223 r1223Den 0 768 768 48 416 r1223Part0 r1223Part1
private theorem r1223S1536N1172 : Budget r1223Packed 1223 r1223Den 1536 1172 806 := @join r1223Packed 1223 r1223Den 1536 768 404 781 25 r1223Part2 r1223Part3
private theorem r1223S0N2708 : Budget r1223Packed 1223 r1223Den 0 2708 1270 := @join r1223Packed 1223 r1223Den 0 1536 1172 464 806 r1223S0N1536 r1223S1536N1172
theorem r1223 : (∑ j : Row, |coeff 1223 j|) ≤ 8/10^11 :=
  close_row 1223 (p:=r1223Packed) (d:=r1223Den) (b:=1270) r1223Bits r1223Scale (by decide) r1223S0N2708
#print axioms r1223
end HopfSpec.MixedReport.FrozenRows.RowBatch
