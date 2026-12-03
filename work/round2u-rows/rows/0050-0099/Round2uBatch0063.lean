import Round2uBatch0063P0
import Round2uBatch0063P1
import Round2uBatch0063P2
import Round2uBatch0063P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0063S0N1536 : Budget r0063Packed 63 r0063Den 0 1536 1444 := @join r0063Packed 63 r0063Den 0 768 768 716 728 r0063Part0 r0063Part1
private theorem r0063S1536N1172 : Budget r0063Packed 63 r0063Den 1536 1172 768 := @join r0063Packed 63 r0063Den 1536 768 404 743 25 r0063Part2 r0063Part3
private theorem r0063S0N2708 : Budget r0063Packed 63 r0063Den 0 2708 2212 := @join r0063Packed 63 r0063Den 0 1536 1172 1444 768 r0063S0N1536 r0063S1536N1172
theorem r0063 : (∑ j : Row, |coeff 63 j|) ≤ 8/10^11 :=
  close_row 63 (p:=r0063Packed) (d:=r0063Den) (b:=2212) r0063Bits r0063Scale (by decide) r0063S0N2708
#print axioms r0063
end HopfSpec.MixedReport.FrozenRows.RowBatch
