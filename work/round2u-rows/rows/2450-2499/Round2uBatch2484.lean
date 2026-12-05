import Round2uBatch2484P0
import Round2uBatch2484P1
import Round2uBatch2484P2
import Round2uBatch2484P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2484S0N1536 : Budget r2484Packed 2484 r2484Den 0 1536 96 := @join r2484Packed 2484 r2484Den 0 768 768 48 48 r2484Part0 r2484Part1
private theorem r2484S1536N1172 : Budget r2484Packed 2484 r2484Den 1536 1172 1028 := @join r2484Packed 2484 r2484Den 1536 768 404 48 980 r2484Part2 r2484Part3
private theorem r2484S0N2708 : Budget r2484Packed 2484 r2484Den 0 2708 1124 := @join r2484Packed 2484 r2484Den 0 1536 1172 96 1028 r2484S0N1536 r2484S1536N1172
theorem r2484 : (∑ j : Row, |coeff 2484 j|) ≤ 8/10^11 :=
  close_row 2484 (p:=r2484Packed) (d:=r2484Den) (b:=1124) r2484Bits r2484Scale (by decide) r2484S0N2708
#print axioms r2484
end HopfSpec.MixedReport.FrozenRows.RowBatch
