import Round2uBatch1408P0
import Round2uBatch1408P1
import Round2uBatch1408P2
import Round2uBatch1408P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1408S0N1536 : Budget r1408Packed 1408 r1408Den 0 1536 194 := @join r1408Packed 1408 r1408Den 0 768 768 48 146 r1408Part0 r1408Part1
private theorem r1408S1536N1172 : Budget r1408Packed 1408 r1408Den 1536 1172 634 := @join r1408Packed 1408 r1408Den 1536 768 404 609 25 r1408Part2 r1408Part3
private theorem r1408S0N2708 : Budget r1408Packed 1408 r1408Den 0 2708 828 := @join r1408Packed 1408 r1408Den 0 1536 1172 194 634 r1408S0N1536 r1408S1536N1172
theorem r1408 : (∑ j : Row, |coeff 1408 j|) ≤ 8/10^11 :=
  close_row 1408 (p:=r1408Packed) (d:=r1408Den) (b:=828) r1408Bits r1408Scale (by decide) r1408S0N2708
#print axioms r1408
end HopfSpec.MixedReport.FrozenRows.RowBatch
