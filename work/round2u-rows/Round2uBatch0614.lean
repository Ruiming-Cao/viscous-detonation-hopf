import Round2uBatch0614P0
import Round2uBatch0614P1
import Round2uBatch0614P2
import Round2uBatch0614P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0614S0N1536 : Budget r0614Packed 614 r0614Den 0 1536 2918 := @join r0614Packed 614 r0614Den 0 768 768 535 2383 r0614Part0 r0614Part1
private theorem r0614S1536N1172 : Budget r0614Packed 614 r0614Den 1536 1172 2247 := @join r0614Packed 614 r0614Den 1536 768 404 2222 25 r0614Part2 r0614Part3
private theorem r0614S0N2708 : Budget r0614Packed 614 r0614Den 0 2708 5165 := @join r0614Packed 614 r0614Den 0 1536 1172 2918 2247 r0614S0N1536 r0614S1536N1172
theorem r0614 : (∑ j : Row, |coeff 614 j|) ≤ 8/10^11 :=
  close_row 614 (p:=r0614Packed) (d:=r0614Den) (b:=5165) r0614Bits r0614Scale (by decide) r0614S0N2708
#print axioms r0614
end HopfSpec.MixedReport.FrozenRows.RowBatch
