import Round2uBatch1768P0
import Round2uBatch1768P1
import Round2uBatch1768P2
import Round2uBatch1768P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1768S0N1536 : Budget r1768Packed 1768 r1768Den 0 1536 96 := @join r1768Packed 1768 r1768Den 0 768 768 48 48 r1768Part0 r1768Part1
private theorem r1768S1536N1172 : Budget r1768Packed 1768 r1768Den 1536 1172 427 := @join r1768Packed 1768 r1768Den 1536 768 404 402 25 r1768Part2 r1768Part3
private theorem r1768S0N2708 : Budget r1768Packed 1768 r1768Den 0 2708 523 := @join r1768Packed 1768 r1768Den 0 1536 1172 96 427 r1768S0N1536 r1768S1536N1172
theorem r1768 : (∑ j : Row, |coeff 1768 j|) ≤ 8/10^11 :=
  close_row 1768 (p:=r1768Packed) (d:=r1768Den) (b:=523) r1768Bits r1768Scale (by decide) r1768S0N2708
#print axioms r1768
end HopfSpec.MixedReport.FrozenRows.RowBatch
