import Round2uBatch0020P0
import Round2uBatch0020P1
import Round2uBatch0020P2
import Round2uBatch0020P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0020S0N1536 : Budget r0020Packed 20 r0020Den 0 1536 1102 := @join r0020Packed 20 r0020Den 0 768 768 528 574 r0020Part0 r0020Part1
private theorem r0020S1536N1172 : Budget r0020Packed 20 r0020Den 1536 1172 601 := @join r0020Packed 20 r0020Den 1536 768 404 576 25 r0020Part2 r0020Part3
private theorem r0020S0N2708 : Budget r0020Packed 20 r0020Den 0 2708 1703 := @join r0020Packed 20 r0020Den 0 1536 1172 1102 601 r0020S0N1536 r0020S1536N1172
theorem r0020 : (∑ j : Row, |coeff 20 j|) ≤ 8/10^11 :=
  close_row 20 (p:=r0020Packed) (d:=r0020Den) (b:=1703) r0020Bits r0020Scale (by decide) r0020S0N2708
#print axioms r0020
end HopfSpec.MixedReport.FrozenRows.RowBatch
