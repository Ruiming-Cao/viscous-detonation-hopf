import Round2uBatch0002P0
import Round2uBatch0002P1
import Round2uBatch0002P2
import Round2uBatch0002P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0002S0N1536 : Budget r0002Packed 2 r0002Den 0 1536 9680 := @join r0002Packed 2 r0002Den 0 768 768 4639 5041 r0002Part0 r0002Part1
private theorem r0002S1536N1172 : Budget r0002Packed 2 r0002Den 1536 1172 5026 := @join r0002Packed 2 r0002Den 1536 768 404 4997 29 r0002Part2 r0002Part3
private theorem r0002S0N2708 : Budget r0002Packed 2 r0002Den 0 2708 14706 := @join r0002Packed 2 r0002Den 0 1536 1172 9680 5026 r0002S0N1536 r0002S1536N1172
theorem r0002 : (∑ j : Row, |coeff 2 j|) ≤ 8/10^11 :=
  close_row 2 (p:=r0002Packed) (d:=r0002Den) (b:=14706) r0002Bits r0002Scale (by decide) r0002S0N2708
#print axioms r0002
end HopfSpec.MixedReport.FrozenRows.RowBatch
