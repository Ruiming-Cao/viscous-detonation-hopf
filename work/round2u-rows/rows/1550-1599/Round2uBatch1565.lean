import Round2uBatch1565P0
import Round2uBatch1565P1
import Round2uBatch1565P2
import Round2uBatch1565P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1565S0N1536 : Budget r1565Packed 1565 r1565Den 0 1536 96 := @join r1565Packed 1565 r1565Den 0 768 768 48 48 r1565Part0 r1565Part1
private theorem r1565S1536N1172 : Budget r1565Packed 1565 r1565Den 1536 1172 1363 := @join r1565Packed 1565 r1565Den 1536 768 404 1338 25 r1565Part2 r1565Part3
private theorem r1565S0N2708 : Budget r1565Packed 1565 r1565Den 0 2708 1459 := @join r1565Packed 1565 r1565Den 0 1536 1172 96 1363 r1565S0N1536 r1565S1536N1172
theorem r1565 : (∑ j : Row, |coeff 1565 j|) ≤ 8/10^11 :=
  close_row 1565 (p:=r1565Packed) (d:=r1565Den) (b:=1459) r1565Bits r1565Scale (by decide) r1565S0N2708
#print axioms r1565
end HopfSpec.MixedReport.FrozenRows.RowBatch
