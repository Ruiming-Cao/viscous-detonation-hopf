import Round2uBatch1655P0
import Round2uBatch1655P1
import Round2uBatch1655P2
import Round2uBatch1655P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1655S0N1536 : Budget r1655Packed 1655 r1655Den 0 1536 96 := @join r1655Packed 1655 r1655Den 0 768 768 48 48 r1655Part0 r1655Part1
private theorem r1655S1536N1172 : Budget r1655Packed 1655 r1655Den 1536 1172 694 := @join r1655Packed 1655 r1655Den 1536 768 404 669 25 r1655Part2 r1655Part3
private theorem r1655S0N2708 : Budget r1655Packed 1655 r1655Den 0 2708 790 := @join r1655Packed 1655 r1655Den 0 1536 1172 96 694 r1655S0N1536 r1655S1536N1172
theorem r1655 : (∑ j : Row, |coeff 1655 j|) ≤ 8/10^11 :=
  close_row 1655 (p:=r1655Packed) (d:=r1655Den) (b:=790) r1655Bits r1655Scale (by decide) r1655S0N2708
#print axioms r1655
end HopfSpec.MixedReport.FrozenRows.RowBatch
