import Round2uBatch0768P0
import Round2uBatch0768P1
import Round2uBatch0768P2
import Round2uBatch0768P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0768S0N1536 : Budget r0768Packed 768 r0768Den 0 1536 618 := @join r0768Packed 768 r0768Den 0 768 768 51 567 r0768Part0 r0768Part1
private theorem r0768S1536N1172 : Budget r0768Packed 768 r0768Den 1536 1172 649 := @join r0768Packed 768 r0768Den 1536 768 404 624 25 r0768Part2 r0768Part3
private theorem r0768S0N2708 : Budget r0768Packed 768 r0768Den 0 2708 1267 := @join r0768Packed 768 r0768Den 0 1536 1172 618 649 r0768S0N1536 r0768S1536N1172
theorem r0768 : (∑ j : Row, |coeff 768 j|) ≤ 8/10^11 :=
  close_row 768 (p:=r0768Packed) (d:=r0768Den) (b:=1267) r0768Bits r0768Scale (by decide) r0768S0N2708
#print axioms r0768
end HopfSpec.MixedReport.FrozenRows.RowBatch
