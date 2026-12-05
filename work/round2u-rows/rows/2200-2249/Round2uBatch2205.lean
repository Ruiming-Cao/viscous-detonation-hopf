import Round2uBatch2205P0
import Round2uBatch2205P1
import Round2uBatch2205P2
import Round2uBatch2205P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2205S0N1536 : Budget r2205Packed 2205 r2205Den 0 1536 96 := @join r2205Packed 2205 r2205Den 0 768 768 48 48 r2205Part0 r2205Part1
private theorem r2205S1536N1172 : Budget r2205Packed 2205 r2205Den 1536 1172 160 := @join r2205Packed 2205 r2205Den 1536 768 404 131 29 r2205Part2 r2205Part3
private theorem r2205S0N2708 : Budget r2205Packed 2205 r2205Den 0 2708 256 := @join r2205Packed 2205 r2205Den 0 1536 1172 96 160 r2205S0N1536 r2205S1536N1172
theorem r2205 : (∑ j : Row, |coeff 2205 j|) ≤ 8/10^11 :=
  close_row 2205 (p:=r2205Packed) (d:=r2205Den) (b:=256) r2205Bits r2205Scale (by decide) r2205S0N2708
#print axioms r2205
end HopfSpec.MixedReport.FrozenRows.RowBatch
