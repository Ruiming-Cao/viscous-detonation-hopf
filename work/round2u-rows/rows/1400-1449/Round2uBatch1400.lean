import Round2uBatch1400P0
import Round2uBatch1400P1
import Round2uBatch1400P2
import Round2uBatch1400P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1400S0N1536 : Budget r1400Packed 1400 r1400Den 0 1536 229 := @join r1400Packed 1400 r1400Den 0 768 768 48 181 r1400Part0 r1400Part1
private theorem r1400S1536N1172 : Budget r1400Packed 1400 r1400Den 1536 1172 576 := @join r1400Packed 1400 r1400Den 1536 768 404 551 25 r1400Part2 r1400Part3
private theorem r1400S0N2708 : Budget r1400Packed 1400 r1400Den 0 2708 805 := @join r1400Packed 1400 r1400Den 0 1536 1172 229 576 r1400S0N1536 r1400S1536N1172
theorem r1400 : (∑ j : Row, |coeff 1400 j|) ≤ 8/10^11 :=
  close_row 1400 (p:=r1400Packed) (d:=r1400Den) (b:=805) r1400Bits r1400Scale (by decide) r1400S0N2708
#print axioms r1400
end HopfSpec.MixedReport.FrozenRows.RowBatch
