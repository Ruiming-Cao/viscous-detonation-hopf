import Round2uBatch2133P0
import Round2uBatch2133P1
import Round2uBatch2133P2
import Round2uBatch2133P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2133S0N1536 : Budget r2133Packed 2133 r2133Den 0 1536 96 := @join r2133Packed 2133 r2133Den 0 768 768 48 48 r2133Part0 r2133Part1
private theorem r2133S1536N1172 : Budget r2133Packed 2133 r2133Den 1536 1172 213 := @join r2133Packed 2133 r2133Den 1536 768 404 188 25 r2133Part2 r2133Part3
private theorem r2133S0N2708 : Budget r2133Packed 2133 r2133Den 0 2708 309 := @join r2133Packed 2133 r2133Den 0 1536 1172 96 213 r2133S0N1536 r2133S1536N1172
theorem r2133 : (∑ j : Row, |coeff 2133 j|) ≤ 8/10^11 :=
  close_row 2133 (p:=r2133Packed) (d:=r2133Den) (b:=309) r2133Bits r2133Scale (by decide) r2133S0N2708
#print axioms r2133
end HopfSpec.MixedReport.FrozenRows.RowBatch
