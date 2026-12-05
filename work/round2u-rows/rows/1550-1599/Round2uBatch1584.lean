import Round2uBatch1584P0
import Round2uBatch1584P1
import Round2uBatch1584P2
import Round2uBatch1584P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1584S0N1536 : Budget r1584Packed 1584 r1584Den 0 1536 96 := @join r1584Packed 1584 r1584Den 0 768 768 48 48 r1584Part0 r1584Part1
private theorem r1584S1536N1172 : Budget r1584Packed 1584 r1584Den 1536 1172 555 := @join r1584Packed 1584 r1584Den 1536 768 404 530 25 r1584Part2 r1584Part3
private theorem r1584S0N2708 : Budget r1584Packed 1584 r1584Den 0 2708 651 := @join r1584Packed 1584 r1584Den 0 1536 1172 96 555 r1584S0N1536 r1584S1536N1172
theorem r1584 : (∑ j : Row, |coeff 1584 j|) ≤ 8/10^11 :=
  close_row 1584 (p:=r1584Packed) (d:=r1584Den) (b:=651) r1584Bits r1584Scale (by decide) r1584S0N2708
#print axioms r1584
end HopfSpec.MixedReport.FrozenRows.RowBatch
