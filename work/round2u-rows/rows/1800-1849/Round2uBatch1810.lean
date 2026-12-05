import Round2uBatch1810P0
import Round2uBatch1810P1
import Round2uBatch1810P2
import Round2uBatch1810P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1810S0N1536 : Budget r1810Packed 1810 r1810Den 0 1536 96 := @join r1810Packed 1810 r1810Den 0 768 768 48 48 r1810Part0 r1810Part1
private theorem r1810S1536N1172 : Budget r1810Packed 1810 r1810Den 1536 1172 1662 := @join r1810Packed 1810 r1810Den 1536 768 404 1637 25 r1810Part2 r1810Part3
private theorem r1810S0N2708 : Budget r1810Packed 1810 r1810Den 0 2708 1758 := @join r1810Packed 1810 r1810Den 0 1536 1172 96 1662 r1810S0N1536 r1810S1536N1172
theorem r1810 : (∑ j : Row, |coeff 1810 j|) ≤ 8/10^11 :=
  close_row 1810 (p:=r1810Packed) (d:=r1810Den) (b:=1758) r1810Bits r1810Scale (by decide) r1810S0N2708
#print axioms r1810
end HopfSpec.MixedReport.FrozenRows.RowBatch
