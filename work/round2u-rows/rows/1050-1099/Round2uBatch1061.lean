import Round2uBatch1061P0
import Round2uBatch1061P1
import Round2uBatch1061P2
import Round2uBatch1061P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1061S0N1536 : Budget r1061Packed 1061 r1061Den 0 1536 968 := @join r1061Packed 1061 r1061Den 0 768 768 48 920 r1061Part0 r1061Part1
private theorem r1061S1536N1172 : Budget r1061Packed 1061 r1061Den 1536 1172 1412 := @join r1061Packed 1061 r1061Den 1536 768 404 1387 25 r1061Part2 r1061Part3
private theorem r1061S0N2708 : Budget r1061Packed 1061 r1061Den 0 2708 2380 := @join r1061Packed 1061 r1061Den 0 1536 1172 968 1412 r1061S0N1536 r1061S1536N1172
theorem r1061 : (∑ j : Row, |coeff 1061 j|) ≤ 8/10^11 :=
  close_row 1061 (p:=r1061Packed) (d:=r1061Den) (b:=2380) r1061Bits r1061Scale (by decide) r1061S0N2708
#print axioms r1061
end HopfSpec.MixedReport.FrozenRows.RowBatch
