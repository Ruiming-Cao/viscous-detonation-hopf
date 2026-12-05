import Round2uBatch1500P0
import Round2uBatch1500P1
import Round2uBatch1500P2
import Round2uBatch1500P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1500S0N1536 : Budget r1500Packed 1500 r1500Den 0 1536 119 := @join r1500Packed 1500 r1500Den 0 768 768 48 71 r1500Part0 r1500Part1
private theorem r1500S1536N1172 : Budget r1500Packed 1500 r1500Den 1536 1172 619 := @join r1500Packed 1500 r1500Den 1536 768 404 594 25 r1500Part2 r1500Part3
private theorem r1500S0N2708 : Budget r1500Packed 1500 r1500Den 0 2708 738 := @join r1500Packed 1500 r1500Den 0 1536 1172 119 619 r1500S0N1536 r1500S1536N1172
theorem r1500 : (∑ j : Row, |coeff 1500 j|) ≤ 8/10^11 :=
  close_row 1500 (p:=r1500Packed) (d:=r1500Den) (b:=738) r1500Bits r1500Scale (by decide) r1500S0N2708
#print axioms r1500
end HopfSpec.MixedReport.FrozenRows.RowBatch
