import Round2uBatch1348P0
import Round2uBatch1348P1
import Round2uBatch1348P2
import Round2uBatch1348P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1348S0N1536 : Budget r1348Packed 1348 r1348Den 0 1536 217 := @join r1348Packed 1348 r1348Den 0 768 768 48 169 r1348Part0 r1348Part1
private theorem r1348S1536N1172 : Budget r1348Packed 1348 r1348Den 1536 1172 603 := @join r1348Packed 1348 r1348Den 1536 768 404 578 25 r1348Part2 r1348Part3
private theorem r1348S0N2708 : Budget r1348Packed 1348 r1348Den 0 2708 820 := @join r1348Packed 1348 r1348Den 0 1536 1172 217 603 r1348S0N1536 r1348S1536N1172
theorem r1348 : (∑ j : Row, |coeff 1348 j|) ≤ 8/10^11 :=
  close_row 1348 (p:=r1348Packed) (d:=r1348Den) (b:=820) r1348Bits r1348Scale (by decide) r1348S0N2708
#print axioms r1348
end HopfSpec.MixedReport.FrozenRows.RowBatch
