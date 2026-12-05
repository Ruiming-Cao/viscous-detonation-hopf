import Round2uBatch0958P0
import Round2uBatch0958P1
import Round2uBatch0958P2
import Round2uBatch0958P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0958S0N1536 : Budget r0958Packed 958 r0958Den 0 1536 1721 := @join r0958Packed 958 r0958Den 0 768 768 48 1673 r0958Part0 r0958Part1
private theorem r0958S1536N1172 : Budget r0958Packed 958 r0958Den 1536 1172 2326 := @join r0958Packed 958 r0958Den 1536 768 404 2301 25 r0958Part2 r0958Part3
private theorem r0958S0N2708 : Budget r0958Packed 958 r0958Den 0 2708 4047 := @join r0958Packed 958 r0958Den 0 1536 1172 1721 2326 r0958S0N1536 r0958S1536N1172
theorem r0958 : (∑ j : Row, |coeff 958 j|) ≤ 8/10^11 :=
  close_row 958 (p:=r0958Packed) (d:=r0958Den) (b:=4047) r0958Bits r0958Scale (by decide) r0958S0N2708
#print axioms r0958
end HopfSpec.MixedReport.FrozenRows.RowBatch
