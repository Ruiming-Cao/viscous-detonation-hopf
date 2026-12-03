import Round2uBatch0014P0
import Round2uBatch0014P1
import Round2uBatch0014P2
import Round2uBatch0014P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0014S0N1536 : Budget r0014Packed 14 r0014Den 0 1536 4514 := @join r0014Packed 14 r0014Den 0 768 768 2235 2279 r0014Part0 r0014Part1
private theorem r0014S1536N1172 : Budget r0014Packed 14 r0014Den 1536 1172 2366 := @join r0014Packed 14 r0014Den 1536 768 404 2340 26 r0014Part2 r0014Part3
private theorem r0014S0N2708 : Budget r0014Packed 14 r0014Den 0 2708 6880 := @join r0014Packed 14 r0014Den 0 1536 1172 4514 2366 r0014S0N1536 r0014S1536N1172
theorem r0014 : (∑ j : Row, |coeff 14 j|) ≤ 8/10^11 :=
  close_row 14 (p:=r0014Packed) (d:=r0014Den) (b:=6880) r0014Bits r0014Scale (by decide) r0014S0N2708
#print axioms r0014
end HopfSpec.MixedReport.FrozenRows.RowBatch
