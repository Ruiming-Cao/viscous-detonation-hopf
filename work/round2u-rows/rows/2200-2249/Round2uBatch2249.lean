import Round2uBatch2249P0
import Round2uBatch2249P1
import Round2uBatch2249P2
import Round2uBatch2249P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2249S0N1536 : Budget r2249Packed 2249 r2249Den 0 1536 96 := @join r2249Packed 2249 r2249Den 0 768 768 48 48 r2249Part0 r2249Part1
private theorem r2249S1536N1172 : Budget r2249Packed 2249 r2249Den 1536 1172 171 := @join r2249Packed 2249 r2249Den 1536 768 404 121 50 r2249Part2 r2249Part3
private theorem r2249S0N2708 : Budget r2249Packed 2249 r2249Den 0 2708 267 := @join r2249Packed 2249 r2249Den 0 1536 1172 96 171 r2249S0N1536 r2249S1536N1172
theorem r2249 : (∑ j : Row, |coeff 2249 j|) ≤ 8/10^11 :=
  close_row 2249 (p:=r2249Packed) (d:=r2249Den) (b:=267) r2249Bits r2249Scale (by decide) r2249S0N2708
#print axioms r2249
end HopfSpec.MixedReport.FrozenRows.RowBatch
