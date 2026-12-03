import Round2uBatch0400P0
import Round2uBatch0400P1
import Round2uBatch0400P2
import Round2uBatch0400P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0400S0N1536 : Budget r0400Packed 400 r0400Den 0 1536 861 := @join r0400Packed 400 r0400Den 0 768 768 292 569 r0400Part0 r0400Part1
private theorem r0400S1536N1172 : Budget r0400Packed 400 r0400Den 1536 1172 649 := @join r0400Packed 400 r0400Den 1536 768 404 624 25 r0400Part2 r0400Part3
private theorem r0400S0N2708 : Budget r0400Packed 400 r0400Den 0 2708 1510 := @join r0400Packed 400 r0400Den 0 1536 1172 861 649 r0400S0N1536 r0400S1536N1172
theorem r0400 : (∑ j : Row, |coeff 400 j|) ≤ 8/10^11 :=
  close_row 400 (p:=r0400Packed) (d:=r0400Den) (b:=1510) r0400Bits r0400Scale (by decide) r0400S0N2708
#print axioms r0400
end HopfSpec.MixedReport.FrozenRows.RowBatch
