import Round2uBatch1756P0
import Round2uBatch1756P1
import Round2uBatch1756P2
import Round2uBatch1756P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1756S0N1536 : Budget r1756Packed 1756 r1756Den 0 1536 96 := @join r1756Packed 1756 r1756Den 0 768 768 48 48 r1756Part0 r1756Part1
private theorem r1756S1536N1172 : Budget r1756Packed 1756 r1756Den 1536 1172 444 := @join r1756Packed 1756 r1756Den 1536 768 404 419 25 r1756Part2 r1756Part3
private theorem r1756S0N2708 : Budget r1756Packed 1756 r1756Den 0 2708 540 := @join r1756Packed 1756 r1756Den 0 1536 1172 96 444 r1756S0N1536 r1756S1536N1172
theorem r1756 : (∑ j : Row, |coeff 1756 j|) ≤ 8/10^11 :=
  close_row 1756 (p:=r1756Packed) (d:=r1756Den) (b:=540) r1756Bits r1756Scale (by decide) r1756S0N2708
#print axioms r1756
end HopfSpec.MixedReport.FrozenRows.RowBatch
