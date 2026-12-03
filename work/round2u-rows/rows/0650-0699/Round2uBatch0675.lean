import Round2uBatch0675P0
import Round2uBatch0675P1
import Round2uBatch0675P2
import Round2uBatch0675P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0675S0N1536 : Budget r0675Packed 675 r0675Den 0 1536 933 := @join r0675Packed 675 r0675Den 0 768 768 177 756 r0675Part0 r0675Part1
private theorem r0675S1536N1172 : Budget r0675Packed 675 r0675Den 1536 1172 787 := @join r0675Packed 675 r0675Den 1536 768 404 762 25 r0675Part2 r0675Part3
private theorem r0675S0N2708 : Budget r0675Packed 675 r0675Den 0 2708 1720 := @join r0675Packed 675 r0675Den 0 1536 1172 933 787 r0675S0N1536 r0675S1536N1172
theorem r0675 : (∑ j : Row, |coeff 675 j|) ≤ 8/10^11 :=
  close_row 675 (p:=r0675Packed) (d:=r0675Den) (b:=1720) r0675Bits r0675Scale (by decide) r0675S0N2708
#print axioms r0675
end HopfSpec.MixedReport.FrozenRows.RowBatch
