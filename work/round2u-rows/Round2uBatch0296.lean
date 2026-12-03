import Round2uBatch0296P0
import Round2uBatch0296P1
import Round2uBatch0296P2
import Round2uBatch0296P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0296S0N1536 : Budget r0296Packed 296 r0296Den 0 1536 890 := @join r0296Packed 296 r0296Den 0 768 768 362 528 r0296Part0 r0296Part1
private theorem r0296S1536N1172 : Budget r0296Packed 296 r0296Den 1536 1172 605 := @join r0296Packed 296 r0296Den 1536 768 404 580 25 r0296Part2 r0296Part3
private theorem r0296S0N2708 : Budget r0296Packed 296 r0296Den 0 2708 1495 := @join r0296Packed 296 r0296Den 0 1536 1172 890 605 r0296S0N1536 r0296S1536N1172
theorem r0296 : (∑ j : Row, |coeff 296 j|) ≤ 8/10^11 :=
  close_row 296 (p:=r0296Packed) (d:=r0296Den) (b:=1495) r0296Bits r0296Scale (by decide) r0296S0N2708
#print axioms r0296
end HopfSpec.MixedReport.FrozenRows.RowBatch
