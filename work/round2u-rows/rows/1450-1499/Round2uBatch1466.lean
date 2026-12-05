import Round2uBatch1466P0
import Round2uBatch1466P1
import Round2uBatch1466P2
import Round2uBatch1466P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1466S0N1536 : Budget r1466Packed 1466 r1466Den 0 1536 310 := @join r1466Packed 1466 r1466Den 0 768 768 48 262 r1466Part0 r1466Part1
private theorem r1466S1536N1172 : Budget r1466Packed 1466 r1466Den 1536 1172 2478 := @join r1466Packed 1466 r1466Den 1536 768 404 2452 26 r1466Part2 r1466Part3
private theorem r1466S0N2708 : Budget r1466Packed 1466 r1466Den 0 2708 2788 := @join r1466Packed 1466 r1466Den 0 1536 1172 310 2478 r1466S0N1536 r1466S1536N1172
theorem r1466 : (∑ j : Row, |coeff 1466 j|) ≤ 8/10^11 :=
  close_row 1466 (p:=r1466Packed) (d:=r1466Den) (b:=2788) r1466Bits r1466Scale (by decide) r1466S0N2708
#print axioms r1466
end HopfSpec.MixedReport.FrozenRows.RowBatch
