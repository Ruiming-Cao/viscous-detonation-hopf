import Round2uBatch1231P0
import Round2uBatch1231P1
import Round2uBatch1231P2
import Round2uBatch1231P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1231S0N1536 : Budget r1231Packed 1231 r1231Den 0 1536 440 := @join r1231Packed 1231 r1231Den 0 768 768 48 392 r1231Part0 r1231Part1
private theorem r1231S1536N1172 : Budget r1231Packed 1231 r1231Den 1536 1172 803 := @join r1231Packed 1231 r1231Den 1536 768 404 778 25 r1231Part2 r1231Part3
private theorem r1231S0N2708 : Budget r1231Packed 1231 r1231Den 0 2708 1243 := @join r1231Packed 1231 r1231Den 0 1536 1172 440 803 r1231S0N1536 r1231S1536N1172
theorem r1231 : (∑ j : Row, |coeff 1231 j|) ≤ 8/10^11 :=
  close_row 1231 (p:=r1231Packed) (d:=r1231Den) (b:=1243) r1231Bits r1231Scale (by decide) r1231S0N2708
#print axioms r1231
end HopfSpec.MixedReport.FrozenRows.RowBatch
