import Round2uBatch2305P0
import Round2uBatch2305P1
import Round2uBatch2305P2
import Round2uBatch2305P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2305S0N1536 : Budget r2305Packed 2305 r2305Den 0 1536 96 := @join r2305Packed 2305 r2305Den 0 768 768 48 48 r2305Part0 r2305Part1
private theorem r2305S1536N1172 : Budget r2305Packed 2305 r2305Den 1536 1172 233 := @join r2305Packed 2305 r2305Den 1536 768 404 56 177 r2305Part2 r2305Part3
private theorem r2305S0N2708 : Budget r2305Packed 2305 r2305Den 0 2708 329 := @join r2305Packed 2305 r2305Den 0 1536 1172 96 233 r2305S0N1536 r2305S1536N1172
theorem r2305 : (∑ j : Row, |coeff 2305 j|) ≤ 8/10^11 :=
  close_row 2305 (p:=r2305Packed) (d:=r2305Den) (b:=329) r2305Bits r2305Scale (by decide) r2305S0N2708
#print axioms r2305
end HopfSpec.MixedReport.FrozenRows.RowBatch
