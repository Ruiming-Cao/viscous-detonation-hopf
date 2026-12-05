import Round2uBatch0778P0
import Round2uBatch0778P1
import Round2uBatch0778P2
import Round2uBatch0778P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0778S0N1536 : Budget r0778Packed 778 r0778Den 0 1536 2329 := @join r0778Packed 778 r0778Den 0 768 768 58 2271 r0778Part0 r0778Part1
private theorem r0778S1536N1172 : Budget r0778Packed 778 r0778Den 1536 1172 2238 := @join r0778Packed 778 r0778Den 1536 768 404 2213 25 r0778Part2 r0778Part3
private theorem r0778S0N2708 : Budget r0778Packed 778 r0778Den 0 2708 4567 := @join r0778Packed 778 r0778Den 0 1536 1172 2329 2238 r0778S0N1536 r0778S1536N1172
theorem r0778 : (∑ j : Row, |coeff 778 j|) ≤ 8/10^11 :=
  close_row 778 (p:=r0778Packed) (d:=r0778Den) (b:=4567) r0778Bits r0778Scale (by decide) r0778S0N2708
#print axioms r0778
end HopfSpec.MixedReport.FrozenRows.RowBatch
