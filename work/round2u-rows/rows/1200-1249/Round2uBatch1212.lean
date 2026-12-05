import Round2uBatch1212P0
import Round2uBatch1212P1
import Round2uBatch1212P2
import Round2uBatch1212P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1212S0N1536 : Budget r1212Packed 1212 r1212Den 0 1536 350 := @join r1212Packed 1212 r1212Den 0 768 768 48 302 r1212Part0 r1212Part1
private theorem r1212S1536N1172 : Budget r1212Packed 1212 r1212Den 1536 1172 600 := @join r1212Packed 1212 r1212Den 1536 768 404 575 25 r1212Part2 r1212Part3
private theorem r1212S0N2708 : Budget r1212Packed 1212 r1212Den 0 2708 950 := @join r1212Packed 1212 r1212Den 0 1536 1172 350 600 r1212S0N1536 r1212S1536N1172
theorem r1212 : (∑ j : Row, |coeff 1212 j|) ≤ 8/10^11 :=
  close_row 1212 (p:=r1212Packed) (d:=r1212Den) (b:=950) r1212Bits r1212Scale (by decide) r1212S0N2708
#print axioms r1212
end HopfSpec.MixedReport.FrozenRows.RowBatch
