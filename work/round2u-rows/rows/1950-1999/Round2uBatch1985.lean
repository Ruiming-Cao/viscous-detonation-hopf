import Round2uBatch1985P0
import Round2uBatch1985P1
import Round2uBatch1985P2
import Round2uBatch1985P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1985S0N1536 : Budget r1985Packed 1985 r1985Den 0 1536 96 := @join r1985Packed 1985 r1985Den 0 768 768 48 48 r1985Part0 r1985Part1
private theorem r1985S1536N1172 : Budget r1985Packed 1985 r1985Den 1536 1172 543 := @join r1985Packed 1985 r1985Den 1536 768 404 518 25 r1985Part2 r1985Part3
private theorem r1985S0N2708 : Budget r1985Packed 1985 r1985Den 0 2708 639 := @join r1985Packed 1985 r1985Den 0 1536 1172 96 543 r1985S0N1536 r1985S1536N1172
theorem r1985 : (∑ j : Row, |coeff 1985 j|) ≤ 8/10^11 :=
  close_row 1985 (p:=r1985Packed) (d:=r1985Den) (b:=639) r1985Bits r1985Scale (by decide) r1985S0N2708
#print axioms r1985
end HopfSpec.MixedReport.FrozenRows.RowBatch
