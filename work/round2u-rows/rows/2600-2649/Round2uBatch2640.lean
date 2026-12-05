import Round2uBatch2640P0
import Round2uBatch2640P1
import Round2uBatch2640P2
import Round2uBatch2640P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2640S0N1536 : Budget r2640Packed 2640 r2640Den 0 1536 96 := @join r2640Packed 2640 r2640Den 0 768 768 48 48 r2640Part0 r2640Part1
private theorem r2640S1536N1172 : Budget r2640Packed 2640 r2640Den 1536 1172 440 := @join r2640Packed 2640 r2640Den 1536 768 404 48 392 r2640Part2 r2640Part3
private theorem r2640S0N2708 : Budget r2640Packed 2640 r2640Den 0 2708 536 := @join r2640Packed 2640 r2640Den 0 1536 1172 96 440 r2640S0N1536 r2640S1536N1172
theorem r2640 : (∑ j : Row, |coeff 2640 j|) ≤ 8/10^11 :=
  close_row 2640 (p:=r2640Packed) (d:=r2640Den) (b:=536) r2640Bits r2640Scale (by decide) r2640S0N2708
#print axioms r2640
end HopfSpec.MixedReport.FrozenRows.RowBatch
