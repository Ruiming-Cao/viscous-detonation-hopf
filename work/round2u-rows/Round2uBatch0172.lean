import Round2uBatch0172P0
import Round2uBatch0172P1
import Round2uBatch0172P2
import Round2uBatch0172P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0172S0N1536 : Budget r0172Packed 172 r0172Den 0 1536 990 := @join r0172Packed 172 r0172Den 0 768 768 428 562 r0172Part0 r0172Part1
private theorem r0172S1536N1172 : Budget r0172Packed 172 r0172Den 1536 1172 625 := @join r0172Packed 172 r0172Den 1536 768 404 600 25 r0172Part2 r0172Part3
private theorem r0172S0N2708 : Budget r0172Packed 172 r0172Den 0 2708 1615 := @join r0172Packed 172 r0172Den 0 1536 1172 990 625 r0172S0N1536 r0172S1536N1172
theorem r0172 : (∑ j : Row, |coeff 172 j|) ≤ 8/10^11 :=
  close_row 172 (p:=r0172Packed) (d:=r0172Den) (b:=1615) r0172Bits r0172Scale (by decide) r0172S0N2708
#print axioms r0172
end HopfSpec.MixedReport.FrozenRows.RowBatch
