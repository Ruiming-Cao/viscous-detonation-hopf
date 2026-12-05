import Round2uBatch1841P0
import Round2uBatch1841P1
import Round2uBatch1841P2
import Round2uBatch1841P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1841S0N1536 : Budget r1841Packed 1841 r1841Den 0 1536 96 := @join r1841Packed 1841 r1841Den 0 768 768 48 48 r1841Part0 r1841Part1
private theorem r1841S1536N1172 : Budget r1841Packed 1841 r1841Den 1536 1172 735 := @join r1841Packed 1841 r1841Den 1536 768 404 710 25 r1841Part2 r1841Part3
private theorem r1841S0N2708 : Budget r1841Packed 1841 r1841Den 0 2708 831 := @join r1841Packed 1841 r1841Den 0 1536 1172 96 735 r1841S0N1536 r1841S1536N1172
theorem r1841 : (∑ j : Row, |coeff 1841 j|) ≤ 8/10^11 :=
  close_row 1841 (p:=r1841Packed) (d:=r1841Den) (b:=831) r1841Bits r1841Scale (by decide) r1841S0N2708
#print axioms r1841
end HopfSpec.MixedReport.FrozenRows.RowBatch
