import Round2uBatch0416P0
import Round2uBatch0416P1
import Round2uBatch0416P2
import Round2uBatch0416P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0416S0N1536 : Budget r0416Packed 416 r0416Den 0 1536 863 := @join r0416Packed 416 r0416Den 0 768 768 284 579 r0416Part0 r0416Part1
private theorem r0416S1536N1172 : Budget r0416Packed 416 r0416Den 1536 1172 605 := @join r0416Packed 416 r0416Den 1536 768 404 580 25 r0416Part2 r0416Part3
private theorem r0416S0N2708 : Budget r0416Packed 416 r0416Den 0 2708 1468 := @join r0416Packed 416 r0416Den 0 1536 1172 863 605 r0416S0N1536 r0416S1536N1172
theorem r0416 : (∑ j : Row, |coeff 416 j|) ≤ 8/10^11 :=
  close_row 416 (p:=r0416Packed) (d:=r0416Den) (b:=1468) r0416Bits r0416Scale (by decide) r0416S0N2708
#print axioms r0416
end HopfSpec.MixedReport.FrozenRows.RowBatch
