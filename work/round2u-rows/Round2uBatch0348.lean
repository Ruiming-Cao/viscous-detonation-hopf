import Round2uBatch0348P0
import Round2uBatch0348P1
import Round2uBatch0348P2
import Round2uBatch0348P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0348S0N1536 : Budget r0348Packed 348 r0348Den 0 1536 905 := @join r0348Packed 348 r0348Den 0 768 768 322 583 r0348Part0 r0348Part1
private theorem r0348S1536N1172 : Budget r0348Packed 348 r0348Den 1536 1172 630 := @join r0348Packed 348 r0348Den 1536 768 404 605 25 r0348Part2 r0348Part3
private theorem r0348S0N2708 : Budget r0348Packed 348 r0348Den 0 2708 1535 := @join r0348Packed 348 r0348Den 0 1536 1172 905 630 r0348S0N1536 r0348S1536N1172
theorem r0348 : (∑ j : Row, |coeff 348 j|) ≤ 8/10^11 :=
  close_row 348 (p:=r0348Packed) (d:=r0348Den) (b:=1535) r0348Bits r0348Scale (by decide) r0348S0N2708
#print axioms r0348
end HopfSpec.MixedReport.FrozenRows.RowBatch
