import Round2uBatch1966P0
import Round2uBatch1966P1
import Round2uBatch1966P2
import Round2uBatch1966P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1966S0N1536 : Budget r1966Packed 1966 r1966Den 0 1536 96 := @join r1966Packed 1966 r1966Den 0 768 768 48 48 r1966Part0 r1966Part1
private theorem r1966S1536N1172 : Budget r1966Packed 1966 r1966Den 1536 1172 1045 := @join r1966Packed 1966 r1966Den 1536 768 404 1019 26 r1966Part2 r1966Part3
private theorem r1966S0N2708 : Budget r1966Packed 1966 r1966Den 0 2708 1141 := @join r1966Packed 1966 r1966Den 0 1536 1172 96 1045 r1966S0N1536 r1966S1536N1172
theorem r1966 : (∑ j : Row, |coeff 1966 j|) ≤ 8/10^11 :=
  close_row 1966 (p:=r1966Packed) (d:=r1966Den) (b:=1141) r1966Bits r1966Scale (by decide) r1966S0N2708
#print axioms r1966
end HopfSpec.MixedReport.FrozenRows.RowBatch
