import Round2uBatch0584P0
import Round2uBatch0584P1
import Round2uBatch0584P2
import Round2uBatch0584P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0584S0N1536 : Budget r0584Packed 584 r0584Den 0 1536 739 := @join r0584Packed 584 r0584Den 0 768 768 171 568 r0584Part0 r0584Part1
private theorem r0584S1536N1172 : Budget r0584Packed 584 r0584Den 1536 1172 600 := @join r0584Packed 584 r0584Den 1536 768 404 575 25 r0584Part2 r0584Part3
private theorem r0584S0N2708 : Budget r0584Packed 584 r0584Den 0 2708 1339 := @join r0584Packed 584 r0584Den 0 1536 1172 739 600 r0584S0N1536 r0584S1536N1172
theorem r0584 : (∑ j : Row, |coeff 584 j|) ≤ 8/10^11 :=
  close_row 584 (p:=r0584Packed) (d:=r0584Den) (b:=1339) r0584Bits r0584Scale (by decide) r0584S0N2708
#print axioms r0584
end HopfSpec.MixedReport.FrozenRows.RowBatch
