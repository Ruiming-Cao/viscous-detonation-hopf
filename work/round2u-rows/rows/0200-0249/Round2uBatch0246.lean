import Round2uBatch0246P0
import Round2uBatch0246P1
import Round2uBatch0246P2
import Round2uBatch0246P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0246S0N1536 : Budget r0246Packed 246 r0246Den 0 1536 3989 := @join r0246Packed 246 r0246Den 0 768 768 1631 2358 r0246Part0 r0246Part1
private theorem r0246S1536N1172 : Budget r0246Packed 246 r0246Den 1536 1172 2495 := @join r0246Packed 246 r0246Den 1536 768 404 2470 25 r0246Part2 r0246Part3
private theorem r0246S0N2708 : Budget r0246Packed 246 r0246Den 0 2708 6484 := @join r0246Packed 246 r0246Den 0 1536 1172 3989 2495 r0246S0N1536 r0246S1536N1172
theorem r0246 : (∑ j : Row, |coeff 246 j|) ≤ 8/10^11 :=
  close_row 246 (p:=r0246Packed) (d:=r0246Den) (b:=6484) r0246Bits r0246Scale (by decide) r0246S0N2708
#print axioms r0246
end HopfSpec.MixedReport.FrozenRows.RowBatch
