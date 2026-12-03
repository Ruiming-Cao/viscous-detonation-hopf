import Round2uBatch0028P0
import Round2uBatch0028P1
import Round2uBatch0028P2
import Round2uBatch0028P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0028S0N1536 : Budget r0028Packed 28 r0028Den 0 1536 1095 := @join r0028Packed 28 r0028Den 0 768 768 523 572 r0028Part0 r0028Part1
private theorem r0028S1536N1172 : Budget r0028Packed 28 r0028Den 1536 1172 618 := @join r0028Packed 28 r0028Den 1536 768 404 593 25 r0028Part2 r0028Part3
private theorem r0028S0N2708 : Budget r0028Packed 28 r0028Den 0 2708 1713 := @join r0028Packed 28 r0028Den 0 1536 1172 1095 618 r0028S0N1536 r0028S1536N1172
theorem r0028 : (∑ j : Row, |coeff 28 j|) ≤ 8/10^11 :=
  close_row 28 (p:=r0028Packed) (d:=r0028Den) (b:=1713) r0028Bits r0028Scale (by decide) r0028S0N2708
#print axioms r0028
end HopfSpec.MixedReport.FrozenRows.RowBatch
