import Round2uBatch0767P0
import Round2uBatch0767P1
import Round2uBatch0767P2
import Round2uBatch0767P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0767S0N1536 : Budget r0767Packed 767 r0767Den 0 1536 862 := @join r0767Packed 767 r0767Den 0 768 768 89 773 r0767Part0 r0767Part1
private theorem r0767S1536N1172 : Budget r0767Packed 767 r0767Den 1536 1172 806 := @join r0767Packed 767 r0767Den 1536 768 404 781 25 r0767Part2 r0767Part3
private theorem r0767S0N2708 : Budget r0767Packed 767 r0767Den 0 2708 1668 := @join r0767Packed 767 r0767Den 0 1536 1172 862 806 r0767S0N1536 r0767S1536N1172
theorem r0767 : (∑ j : Row, |coeff 767 j|) ≤ 8/10^11 :=
  close_row 767 (p:=r0767Packed) (d:=r0767Den) (b:=1668) r0767Bits r0767Scale (by decide) r0767S0N2708
#print axioms r0767
end HopfSpec.MixedReport.FrozenRows.RowBatch
