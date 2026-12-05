import Round2uBatch1694P0
import Round2uBatch1694P1
import Round2uBatch1694P2
import Round2uBatch1694P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1694S0N1536 : Budget r1694Packed 1694 r1694Den 0 1536 96 := @join r1694Packed 1694 r1694Den 0 768 768 48 48 r1694Part0 r1694Part1
private theorem r1694S1536N1172 : Budget r1694Packed 1694 r1694Den 1536 1172 1767 := @join r1694Packed 1694 r1694Den 1536 768 404 1741 26 r1694Part2 r1694Part3
private theorem r1694S0N2708 : Budget r1694Packed 1694 r1694Den 0 2708 1863 := @join r1694Packed 1694 r1694Den 0 1536 1172 96 1767 r1694S0N1536 r1694S1536N1172
theorem r1694 : (∑ j : Row, |coeff 1694 j|) ≤ 8/10^11 :=
  close_row 1694 (p:=r1694Packed) (d:=r1694Den) (b:=1863) r1694Bits r1694Scale (by decide) r1694S0N2708
#print axioms r1694
end HopfSpec.MixedReport.FrozenRows.RowBatch
