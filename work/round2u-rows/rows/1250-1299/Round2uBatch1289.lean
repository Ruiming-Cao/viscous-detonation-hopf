import Round2uBatch1289P0
import Round2uBatch1289P1
import Round2uBatch1289P2
import Round2uBatch1289P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1289S0N1536 : Budget r1289Packed 1289 r1289Den 0 1536 644 := @join r1289Packed 1289 r1289Den 0 768 768 48 596 r1289Part0 r1289Part1
private theorem r1289S1536N1172 : Budget r1289Packed 1289 r1289Den 1536 1172 1323 := @join r1289Packed 1289 r1289Den 1536 768 404 1298 25 r1289Part2 r1289Part3
private theorem r1289S0N2708 : Budget r1289Packed 1289 r1289Den 0 2708 1967 := @join r1289Packed 1289 r1289Den 0 1536 1172 644 1323 r1289S0N1536 r1289S1536N1172
theorem r1289 : (∑ j : Row, |coeff 1289 j|) ≤ 8/10^11 :=
  close_row 1289 (p:=r1289Packed) (d:=r1289Den) (b:=1967) r1289Bits r1289Scale (by decide) r1289S0N2708
#print axioms r1289
end HopfSpec.MixedReport.FrozenRows.RowBatch
