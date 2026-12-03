import Round2uBatch0184P0
import Round2uBatch0184P1
import Round2uBatch0184P2
import Round2uBatch0184P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0184S0N1536 : Budget r0184Packed 184 r0184Den 0 1536 963 := @join r0184Packed 184 r0184Den 0 768 768 424 539 r0184Part0 r0184Part1
private theorem r0184S1536N1172 : Budget r0184Packed 184 r0184Den 1536 1172 615 := @join r0184Packed 184 r0184Den 1536 768 404 590 25 r0184Part2 r0184Part3
private theorem r0184S0N2708 : Budget r0184Packed 184 r0184Den 0 2708 1578 := @join r0184Packed 184 r0184Den 0 1536 1172 963 615 r0184S0N1536 r0184S1536N1172
theorem r0184 : (∑ j : Row, |coeff 184 j|) ≤ 8/10^11 :=
  close_row 184 (p:=r0184Packed) (d:=r0184Den) (b:=1578) r0184Bits r0184Scale (by decide) r0184S0N2708
#print axioms r0184
end HopfSpec.MixedReport.FrozenRows.RowBatch
