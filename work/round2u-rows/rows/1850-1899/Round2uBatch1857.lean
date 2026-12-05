import Round2uBatch1857P0
import Round2uBatch1857P1
import Round2uBatch1857P2
import Round2uBatch1857P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1857S0N1536 : Budget r1857Packed 1857 r1857Den 0 1536 96 := @join r1857Packed 1857 r1857Den 0 768 768 48 48 r1857Part0 r1857Part1
private theorem r1857S1536N1172 : Budget r1857Packed 1857 r1857Den 1536 1172 776 := @join r1857Packed 1857 r1857Den 1536 768 404 751 25 r1857Part2 r1857Part3
private theorem r1857S0N2708 : Budget r1857Packed 1857 r1857Den 0 2708 872 := @join r1857Packed 1857 r1857Den 0 1536 1172 96 776 r1857S0N1536 r1857S1536N1172
theorem r1857 : (∑ j : Row, |coeff 1857 j|) ≤ 8/10^11 :=
  close_row 1857 (p:=r1857Packed) (d:=r1857Den) (b:=872) r1857Bits r1857Scale (by decide) r1857S0N2708
#print axioms r1857
end HopfSpec.MixedReport.FrozenRows.RowBatch
