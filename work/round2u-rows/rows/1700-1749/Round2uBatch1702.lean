import Round2uBatch1702P0
import Round2uBatch1702P1
import Round2uBatch1702P2
import Round2uBatch1702P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1702S0N1536 : Budget r1702Packed 1702 r1702Den 0 1536 96 := @join r1702Packed 1702 r1702Den 0 768 768 48 48 r1702Part0 r1702Part1
private theorem r1702S1536N1172 : Budget r1702Packed 1702 r1702Den 1536 1172 1717 := @join r1702Packed 1702 r1702Den 1536 768 404 1692 25 r1702Part2 r1702Part3
private theorem r1702S0N2708 : Budget r1702Packed 1702 r1702Den 0 2708 1813 := @join r1702Packed 1702 r1702Den 0 1536 1172 96 1717 r1702S0N1536 r1702S1536N1172
theorem r1702 : (∑ j : Row, |coeff 1702 j|) ≤ 8/10^11 :=
  close_row 1702 (p:=r1702Packed) (d:=r1702Den) (b:=1813) r1702Bits r1702Scale (by decide) r1702S0N2708
#print axioms r1702
end HopfSpec.MixedReport.FrozenRows.RowBatch
