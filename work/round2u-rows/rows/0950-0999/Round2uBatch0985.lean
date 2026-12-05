import Round2uBatch0985P0
import Round2uBatch0985P1
import Round2uBatch0985P2
import Round2uBatch0985P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0985S0N1536 : Budget r0985Packed 985 r0985Den 0 1536 1084 := @join r0985Packed 985 r0985Den 0 768 768 48 1036 r0985Part0 r0985Part1
private theorem r0985S1536N1172 : Budget r0985Packed 985 r0985Den 1536 1172 1414 := @join r0985Packed 985 r0985Den 1536 768 404 1389 25 r0985Part2 r0985Part3
private theorem r0985S0N2708 : Budget r0985Packed 985 r0985Den 0 2708 2498 := @join r0985Packed 985 r0985Den 0 1536 1172 1084 1414 r0985S0N1536 r0985S1536N1172
theorem r0985 : (∑ j : Row, |coeff 985 j|) ≤ 8/10^11 :=
  close_row 985 (p:=r0985Packed) (d:=r0985Den) (b:=2498) r0985Bits r0985Scale (by decide) r0985S0N2708
#print axioms r0985
end HopfSpec.MixedReport.FrozenRows.RowBatch
