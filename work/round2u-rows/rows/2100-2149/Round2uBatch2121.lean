import Round2uBatch2121P0
import Round2uBatch2121P1
import Round2uBatch2121P2
import Round2uBatch2121P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2121S0N1536 : Budget r2121Packed 2121 r2121Den 0 1536 96 := @join r2121Packed 2121 r2121Den 0 768 768 48 48 r2121Part0 r2121Part1
private theorem r2121S1536N1172 : Budget r2121Packed 2121 r2121Den 1536 1172 250 := @join r2121Packed 2121 r2121Den 1536 768 404 225 25 r2121Part2 r2121Part3
private theorem r2121S0N2708 : Budget r2121Packed 2121 r2121Den 0 2708 346 := @join r2121Packed 2121 r2121Den 0 1536 1172 96 250 r2121S0N1536 r2121S1536N1172
theorem r2121 : (∑ j : Row, |coeff 2121 j|) ≤ 8/10^11 :=
  close_row 2121 (p:=r2121Packed) (d:=r2121Den) (b:=346) r2121Bits r2121Scale (by decide) r2121S0N2708
#print axioms r2121
end HopfSpec.MixedReport.FrozenRows.RowBatch
