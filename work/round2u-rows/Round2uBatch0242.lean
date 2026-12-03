import Round2uBatch0242P0
import Round2uBatch0242P1
import Round2uBatch0242P2
import Round2uBatch0242P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0242S0N1536 : Budget r0242Packed 242 r0242Den 0 1536 3976 := @join r0242Packed 242 r0242Den 0 768 768 1642 2334 r0242Part0 r0242Part1
private theorem r0242S1536N1172 : Budget r0242Packed 242 r0242Den 1536 1172 2391 := @join r0242Packed 242 r0242Den 1536 768 404 2366 25 r0242Part2 r0242Part3
private theorem r0242S0N2708 : Budget r0242Packed 242 r0242Den 0 2708 6367 := @join r0242Packed 242 r0242Den 0 1536 1172 3976 2391 r0242S0N1536 r0242S1536N1172
theorem r0242 : (∑ j : Row, |coeff 242 j|) ≤ 8/10^11 :=
  close_row 242 (p:=r0242Packed) (d:=r0242Den) (b:=6367) r0242Bits r0242Scale (by decide) r0242S0N2708
#print axioms r0242
end HopfSpec.MixedReport.FrozenRows.RowBatch
