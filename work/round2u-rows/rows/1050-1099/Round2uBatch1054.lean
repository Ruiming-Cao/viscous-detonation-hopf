import Round2uBatch1054P0
import Round2uBatch1054P1
import Round2uBatch1054P2
import Round2uBatch1054P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1054S0N1536 : Budget r1054Packed 1054 r1054Den 0 1536 1508 := @join r1054Packed 1054 r1054Den 0 768 768 48 1460 r1054Part0 r1054Part1
private theorem r1054S1536N1172 : Budget r1054Packed 1054 r1054Den 1536 1172 2283 := @join r1054Packed 1054 r1054Den 1536 768 404 2258 25 r1054Part2 r1054Part3
private theorem r1054S0N2708 : Budget r1054Packed 1054 r1054Den 0 2708 3791 := @join r1054Packed 1054 r1054Den 0 1536 1172 1508 2283 r1054S0N1536 r1054S1536N1172
theorem r1054 : (∑ j : Row, |coeff 1054 j|) ≤ 8/10^11 :=
  close_row 1054 (p:=r1054Packed) (d:=r1054Den) (b:=3791) r1054Bits r1054Scale (by decide) r1054S0N2708
#print axioms r1054
end HopfSpec.MixedReport.FrozenRows.RowBatch
