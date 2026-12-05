import Round2uBatch2123P0
import Round2uBatch2123P1
import Round2uBatch2123P2
import Round2uBatch2123P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2123S0N1536 : Budget r2123Packed 2123 r2123Den 0 1536 96 := @join r2123Packed 2123 r2123Den 0 768 768 48 48 r2123Part0 r2123Part1
private theorem r2123S1536N1172 : Budget r2123Packed 2123 r2123Den 1536 1172 213 := @join r2123Packed 2123 r2123Den 1536 768 404 188 25 r2123Part2 r2123Part3
private theorem r2123S0N2708 : Budget r2123Packed 2123 r2123Den 0 2708 309 := @join r2123Packed 2123 r2123Den 0 1536 1172 96 213 r2123S0N1536 r2123S1536N1172
theorem r2123 : (∑ j : Row, |coeff 2123 j|) ≤ 8/10^11 :=
  close_row 2123 (p:=r2123Packed) (d:=r2123Den) (b:=309) r2123Bits r2123Scale (by decide) r2123S0N2708
#print axioms r2123
end HopfSpec.MixedReport.FrozenRows.RowBatch
