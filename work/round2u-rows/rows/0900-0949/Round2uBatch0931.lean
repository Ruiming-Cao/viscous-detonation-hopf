import Round2uBatch0931P0
import Round2uBatch0931P1
import Round2uBatch0931P2
import Round2uBatch0931P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0931S0N1536 : Budget r0931Packed 931 r0931Den 0 1536 721 := @join r0931Packed 931 r0931Den 0 768 768 48 673 r0931Part0 r0931Part1
private theorem r0931S1536N1172 : Budget r0931Packed 931 r0931Den 1536 1172 810 := @join r0931Packed 931 r0931Den 1536 768 404 785 25 r0931Part2 r0931Part3
private theorem r0931S0N2708 : Budget r0931Packed 931 r0931Den 0 2708 1531 := @join r0931Packed 931 r0931Den 0 1536 1172 721 810 r0931S0N1536 r0931S1536N1172
theorem r0931 : (∑ j : Row, |coeff 931 j|) ≤ 8/10^11 :=
  close_row 931 (p:=r0931Packed) (d:=r0931Den) (b:=1531) r0931Bits r0931Scale (by decide) r0931S0N2708
#print axioms r0931
end HopfSpec.MixedReport.FrozenRows.RowBatch
