import Round2uBatch0297P0
import Round2uBatch0297P1
import Round2uBatch0297P2
import Round2uBatch0297P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0297S0N1536 : Budget r0297Packed 297 r0297Den 0 1536 2107 := @join r0297Packed 297 r0297Den 0 768 768 809 1298 r0297Part0 r0297Part1
private theorem r0297S1536N1172 : Budget r0297Packed 297 r0297Den 1536 1172 1368 := @join r0297Packed 297 r0297Den 1536 768 404 1343 25 r0297Part2 r0297Part3
private theorem r0297S0N2708 : Budget r0297Packed 297 r0297Den 0 2708 3475 := @join r0297Packed 297 r0297Den 0 1536 1172 2107 1368 r0297S0N1536 r0297S1536N1172
theorem r0297 : (∑ j : Row, |coeff 297 j|) ≤ 8/10^11 :=
  close_row 297 (p:=r0297Packed) (d:=r0297Den) (b:=3475) r0297Bits r0297Scale (by decide) r0297S0N2708
#print axioms r0297
end HopfSpec.MixedReport.FrozenRows.RowBatch
