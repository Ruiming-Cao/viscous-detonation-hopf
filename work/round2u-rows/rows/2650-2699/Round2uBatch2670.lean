import Round2uBatch2670P0
import Round2uBatch2670P1
import Round2uBatch2670P2
import Round2uBatch2670P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2670S0N1536 : Budget r2670Packed 2670 r2670Den 0 1536 96 := @join r2670Packed 2670 r2670Den 0 768 768 48 48 r2670Part0 r2670Part1
private theorem r2670S1536N1172 : Budget r2670Packed 2670 r2670Den 1536 1172 2738 := @join r2670Packed 2670 r2670Den 1536 768 404 48 2690 r2670Part2 r2670Part3
private theorem r2670S0N2708 : Budget r2670Packed 2670 r2670Den 0 2708 2834 := @join r2670Packed 2670 r2670Den 0 1536 1172 96 2738 r2670S0N1536 r2670S1536N1172
theorem r2670 : (∑ j : Row, |coeff 2670 j|) ≤ 8/10^11 :=
  close_row 2670 (p:=r2670Packed) (d:=r2670Den) (b:=2834) r2670Bits r2670Scale (by decide) r2670S0N2708
#print axioms r2670
end HopfSpec.MixedReport.FrozenRows.RowBatch
