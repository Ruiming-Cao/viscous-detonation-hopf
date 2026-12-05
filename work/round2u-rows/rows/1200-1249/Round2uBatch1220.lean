import Round2uBatch1220P0
import Round2uBatch1220P1
import Round2uBatch1220P2
import Round2uBatch1220P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1220S0N1536 : Budget r1220Packed 1220 r1220Den 0 1536 341 := @join r1220Packed 1220 r1220Den 0 768 768 48 293 r1220Part0 r1220Part1
private theorem r1220S1536N1172 : Budget r1220Packed 1220 r1220Den 1536 1172 612 := @join r1220Packed 1220 r1220Den 1536 768 404 587 25 r1220Part2 r1220Part3
private theorem r1220S0N2708 : Budget r1220Packed 1220 r1220Den 0 2708 953 := @join r1220Packed 1220 r1220Den 0 1536 1172 341 612 r1220S0N1536 r1220S1536N1172
theorem r1220 : (∑ j : Row, |coeff 1220 j|) ≤ 8/10^11 :=
  close_row 1220 (p:=r1220Packed) (d:=r1220Den) (b:=953) r1220Bits r1220Scale (by decide) r1220S0N2708
#print axioms r1220
end HopfSpec.MixedReport.FrozenRows.RowBatch
