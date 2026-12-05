import Round2uBatch1490P0
import Round2uBatch1490P1
import Round2uBatch1490P2
import Round2uBatch1490P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1490S0N1536 : Budget r1490Packed 1490 r1490Den 0 1536 256 := @join r1490Packed 1490 r1490Den 0 768 768 48 208 r1490Part0 r1490Part1
private theorem r1490S1536N1172 : Budget r1490Packed 1490 r1490Den 1536 1172 2481 := @join r1490Packed 1490 r1490Den 1536 768 404 2455 26 r1490Part2 r1490Part3
private theorem r1490S0N2708 : Budget r1490Packed 1490 r1490Den 0 2708 2737 := @join r1490Packed 1490 r1490Den 0 1536 1172 256 2481 r1490S0N1536 r1490S1536N1172
theorem r1490 : (∑ j : Row, |coeff 1490 j|) ≤ 8/10^11 :=
  close_row 1490 (p:=r1490Packed) (d:=r1490Den) (b:=2737) r1490Bits r1490Scale (by decide) r1490S0N2708
#print axioms r1490
end HopfSpec.MixedReport.FrozenRows.RowBatch
