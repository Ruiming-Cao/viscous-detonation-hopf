import Round2uBatch2160P0
import Round2uBatch2160P1
import Round2uBatch2160P2
import Round2uBatch2160P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2160S0N1536 : Budget r2160Packed 2160 r2160Den 0 1536 96 := @join r2160Packed 2160 r2160Den 0 768 768 48 48 r2160Part0 r2160Part1
private theorem r2160S1536N1172 : Budget r2160Packed 2160 r2160Den 1536 1172 106 := @join r2160Packed 2160 r2160Den 1536 768 404 81 25 r2160Part2 r2160Part3
private theorem r2160S0N2708 : Budget r2160Packed 2160 r2160Den 0 2708 202 := @join r2160Packed 2160 r2160Den 0 1536 1172 96 106 r2160S0N1536 r2160S1536N1172
theorem r2160 : (∑ j : Row, |coeff 2160 j|) ≤ 8/10^11 :=
  close_row 2160 (p:=r2160Packed) (d:=r2160Den) (b:=202) r2160Bits r2160Scale (by decide) r2160S0N2708
#print axioms r2160
end HopfSpec.MixedReport.FrozenRows.RowBatch
