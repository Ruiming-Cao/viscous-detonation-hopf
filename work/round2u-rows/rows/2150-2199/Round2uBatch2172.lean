import Round2uBatch2172P0
import Round2uBatch2172P1
import Round2uBatch2172P2
import Round2uBatch2172P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2172S0N1536 : Budget r2172Packed 2172 r2172Den 0 1536 96 := @join r2172Packed 2172 r2172Den 0 768 768 48 48 r2172Part0 r2172Part1
private theorem r2172S1536N1172 : Budget r2172Packed 2172 r2172Den 1536 1172 101 := @join r2172Packed 2172 r2172Den 1536 768 404 76 25 r2172Part2 r2172Part3
private theorem r2172S0N2708 : Budget r2172Packed 2172 r2172Den 0 2708 197 := @join r2172Packed 2172 r2172Den 0 1536 1172 96 101 r2172S0N1536 r2172S1536N1172
theorem r2172 : (∑ j : Row, |coeff 2172 j|) ≤ 8/10^11 :=
  close_row 2172 (p:=r2172Packed) (d:=r2172Den) (b:=197) r2172Bits r2172Scale (by decide) r2172S0N2708
#print axioms r2172
end HopfSpec.MixedReport.FrozenRows.RowBatch
