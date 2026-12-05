import Round2uBatch0806P0
import Round2uBatch0806P1
import Round2uBatch0806P2
import Round2uBatch0806P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0806S0N1536 : Budget r0806Packed 806 r0806Den 0 1536 2251 := @join r0806Packed 806 r0806Den 0 768 768 48 2203 r0806Part0 r0806Part1
private theorem r0806S1536N1172 : Budget r0806Packed 806 r0806Den 1536 1172 2276 := @join r0806Packed 806 r0806Den 1536 768 404 2251 25 r0806Part2 r0806Part3
private theorem r0806S0N2708 : Budget r0806Packed 806 r0806Den 0 2708 4527 := @join r0806Packed 806 r0806Den 0 1536 1172 2251 2276 r0806S0N1536 r0806S1536N1172
theorem r0806 : (∑ j : Row, |coeff 806 j|) ≤ 8/10^11 :=
  close_row 806 (p:=r0806Packed) (d:=r0806Den) (b:=4527) r0806Bits r0806Scale (by decide) r0806S0N2708
#print axioms r0806
end HopfSpec.MixedReport.FrozenRows.RowBatch
