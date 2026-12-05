import Round2uBatch1595P0
import Round2uBatch1595P1
import Round2uBatch1595P2
import Round2uBatch1595P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1595S0N1536 : Budget r1595Packed 1595 r1595Den 0 1536 96 := @join r1595Packed 1595 r1595Den 0 768 768 48 48 r1595Part0 r1595Part1
private theorem r1595S1536N1172 : Budget r1595Packed 1595 r1595Den 1536 1172 777 := @join r1595Packed 1595 r1595Den 1536 768 404 752 25 r1595Part2 r1595Part3
private theorem r1595S0N2708 : Budget r1595Packed 1595 r1595Den 0 2708 873 := @join r1595Packed 1595 r1595Den 0 1536 1172 96 777 r1595S0N1536 r1595S1536N1172
theorem r1595 : (∑ j : Row, |coeff 1595 j|) ≤ 8/10^11 :=
  close_row 1595 (p:=r1595Packed) (d:=r1595Den) (b:=873) r1595Bits r1595Scale (by decide) r1595S0N2708
#print axioms r1595
end HopfSpec.MixedReport.FrozenRows.RowBatch
