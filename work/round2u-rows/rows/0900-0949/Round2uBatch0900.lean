import Round2uBatch0900P0
import Round2uBatch0900P1
import Round2uBatch0900P2
import Round2uBatch0900P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0900S0N1536 : Budget r0900Packed 900 r0900Den 0 1536 535 := @join r0900Packed 900 r0900Den 0 768 768 48 487 r0900Part0 r0900Part1
private theorem r0900S1536N1172 : Budget r0900Packed 900 r0900Den 1536 1172 625 := @join r0900Packed 900 r0900Den 1536 768 404 600 25 r0900Part2 r0900Part3
private theorem r0900S0N2708 : Budget r0900Packed 900 r0900Den 0 2708 1160 := @join r0900Packed 900 r0900Den 0 1536 1172 535 625 r0900S0N1536 r0900S1536N1172
theorem r0900 : (∑ j : Row, |coeff 900 j|) ≤ 8/10^11 :=
  close_row 900 (p:=r0900Packed) (d:=r0900Den) (b:=1160) r0900Bits r0900Scale (by decide) r0900S0N2708
#print axioms r0900
end HopfSpec.MixedReport.FrozenRows.RowBatch
