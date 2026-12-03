import Round2uBatch0536P0
import Round2uBatch0536P1
import Round2uBatch0536P2
import Round2uBatch0536P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0536S0N1536 : Budget r0536Packed 536 r0536Den 0 1536 773 := @join r0536Packed 536 r0536Den 0 768 768 203 570 r0536Part0 r0536Part1
private theorem r0536S1536N1172 : Budget r0536Packed 536 r0536Den 1536 1172 628 := @join r0536Packed 536 r0536Den 1536 768 404 603 25 r0536Part2 r0536Part3
private theorem r0536S0N2708 : Budget r0536Packed 536 r0536Den 0 2708 1401 := @join r0536Packed 536 r0536Den 0 1536 1172 773 628 r0536S0N1536 r0536S1536N1172
theorem r0536 : (∑ j : Row, |coeff 536 j|) ≤ 8/10^11 :=
  close_row 536 (p:=r0536Packed) (d:=r0536Den) (b:=1401) r0536Bits r0536Scale (by decide) r0536S0N2708
#print axioms r0536
end HopfSpec.MixedReport.FrozenRows.RowBatch
