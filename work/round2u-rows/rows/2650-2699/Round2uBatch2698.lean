import Round2uBatch2698P0
import Round2uBatch2698P1
import Round2uBatch2698P2
import Round2uBatch2698P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2698S0N1536 : Budget r2698Packed 2698 r2698Den 0 1536 96 := @join r2698Packed 2698 r2698Den 0 768 768 48 48 r2698Part0 r2698Part1
private theorem r2698S1536N1172 : Budget r2698Packed 2698 r2698Den 1536 1172 84 := @join r2698Packed 2698 r2698Den 1536 768 404 48 36 r2698Part2 r2698Part3
private theorem r2698S0N2708 : Budget r2698Packed 2698 r2698Den 0 2708 180 := @join r2698Packed 2698 r2698Den 0 1536 1172 96 84 r2698S0N1536 r2698S1536N1172
theorem r2698 : (∑ j : Row, |coeff 2698 j|) ≤ 8/10^11 :=
  close_row 2698 (p:=r2698Packed) (d:=r2698Den) (b:=180) r2698Bits r2698Scale (by decide) r2698S0N2708
#print axioms r2698
end HopfSpec.MixedReport.FrozenRows.RowBatch
