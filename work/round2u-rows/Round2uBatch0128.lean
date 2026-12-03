import Round2uBatch0128P0
import Round2uBatch0128P1
import Round2uBatch0128P2
import Round2uBatch0128P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0128S0N1536 : Budget r0128Packed 128 r0128Den 0 1536 1084 := @join r0128Packed 128 r0128Den 0 768 768 462 622 r0128Part0 r0128Part1
private theorem r0128S1536N1172 : Budget r0128Packed 128 r0128Den 1536 1172 606 := @join r0128Packed 128 r0128Den 1536 768 404 581 25 r0128Part2 r0128Part3
private theorem r0128S0N2708 : Budget r0128Packed 128 r0128Den 0 2708 1690 := @join r0128Packed 128 r0128Den 0 1536 1172 1084 606 r0128S0N1536 r0128S1536N1172
theorem r0128 : (∑ j : Row, |coeff 128 j|) ≤ 8/10^11 :=
  close_row 128 (p:=r0128Packed) (d:=r0128Den) (b:=1690) r0128Bits r0128Scale (by decide) r0128S0N2708
#print axioms r0128
end HopfSpec.MixedReport.FrozenRows.RowBatch
