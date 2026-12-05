import Round2uBatch1495P0
import Round2uBatch1495P1
import Round2uBatch1495P2
import Round2uBatch1495P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1495S0N1536 : Budget r1495Packed 1495 r1495Den 0 1536 161 := @join r1495Packed 1495 r1495Den 0 768 768 48 113 r1495Part0 r1495Part1
private theorem r1495S1536N1172 : Budget r1495Packed 1495 r1495Den 1536 1172 787 := @join r1495Packed 1495 r1495Den 1536 768 404 762 25 r1495Part2 r1495Part3
private theorem r1495S0N2708 : Budget r1495Packed 1495 r1495Den 0 2708 948 := @join r1495Packed 1495 r1495Den 0 1536 1172 161 787 r1495S0N1536 r1495S1536N1172
theorem r1495 : (∑ j : Row, |coeff 1495 j|) ≤ 8/10^11 :=
  close_row 1495 (p:=r1495Packed) (d:=r1495Den) (b:=948) r1495Bits r1495Scale (by decide) r1495S0N2708
#print axioms r1495
end HopfSpec.MixedReport.FrozenRows.RowBatch
