import Round2uBatch0514P0
import Round2uBatch0514P1
import Round2uBatch0514P2
import Round2uBatch0514P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0514S0N1536 : Budget r0514Packed 514 r0514Den 0 1536 3217 := @join r0514Packed 514 r0514Den 0 768 768 810 2407 r0514Part0 r0514Part1
private theorem r0514S1536N1172 : Budget r0514Packed 514 r0514Den 1536 1172 2522 := @join r0514Packed 514 r0514Den 1536 768 404 2497 25 r0514Part2 r0514Part3
private theorem r0514S0N2708 : Budget r0514Packed 514 r0514Den 0 2708 5739 := @join r0514Packed 514 r0514Den 0 1536 1172 3217 2522 r0514S0N1536 r0514S1536N1172
theorem r0514 : (∑ j : Row, |coeff 514 j|) ≤ 8/10^11 :=
  close_row 514 (p:=r0514Packed) (d:=r0514Den) (b:=5739) r0514Bits r0514Scale (by decide) r0514S0N2708
#print axioms r0514
end HopfSpec.MixedReport.FrozenRows.RowBatch
