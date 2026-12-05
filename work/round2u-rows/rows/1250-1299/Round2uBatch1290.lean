import Round2uBatch1290P0
import Round2uBatch1290P1
import Round2uBatch1290P2
import Round2uBatch1290P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1290S0N1536 : Budget r1290Packed 1290 r1290Den 0 1536 930 := @join r1290Packed 1290 r1290Den 0 768 768 48 882 r1290Part0 r1290Part1
private theorem r1290S1536N1172 : Budget r1290Packed 1290 r1290Den 1536 1172 2455 := @join r1290Packed 1290 r1290Den 1536 768 404 2429 26 r1290Part2 r1290Part3
private theorem r1290S0N2708 : Budget r1290Packed 1290 r1290Den 0 2708 3385 := @join r1290Packed 1290 r1290Den 0 1536 1172 930 2455 r1290S0N1536 r1290S1536N1172
theorem r1290 : (∑ j : Row, |coeff 1290 j|) ≤ 8/10^11 :=
  close_row 1290 (p:=r1290Packed) (d:=r1290Den) (b:=3385) r1290Bits r1290Scale (by decide) r1290S0N2708
#print axioms r1290
end HopfSpec.MixedReport.FrozenRows.RowBatch
