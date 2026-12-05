import Round2uBatch2220P0
import Round2uBatch2220P1
import Round2uBatch2220P2
import Round2uBatch2220P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2220S0N1536 : Budget r2220Packed 2220 r2220Den 0 1536 96 := @join r2220Packed 2220 r2220Den 0 768 768 48 48 r2220Part0 r2220Part1
private theorem r2220S1536N1172 : Budget r2220Packed 2220 r2220Den 1536 1172 99 := @join r2220Packed 2220 r2220Den 1536 768 404 74 25 r2220Part2 r2220Part3
private theorem r2220S0N2708 : Budget r2220Packed 2220 r2220Den 0 2708 195 := @join r2220Packed 2220 r2220Den 0 1536 1172 96 99 r2220S0N1536 r2220S1536N1172
theorem r2220 : (∑ j : Row, |coeff 2220 j|) ≤ 8/10^11 :=
  close_row 2220 (p:=r2220Packed) (d:=r2220Den) (b:=195) r2220Bits r2220Scale (by decide) r2220S0N2708
#print axioms r2220
end HopfSpec.MixedReport.FrozenRows.RowBatch
