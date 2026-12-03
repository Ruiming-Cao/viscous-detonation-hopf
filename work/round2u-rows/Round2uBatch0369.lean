import Round2uBatch0369P0
import Round2uBatch0369P1
import Round2uBatch0369P2
import Round2uBatch0369P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0369S0N1536 : Budget r0369Packed 369 r0369Den 0 1536 2063 := @join r0369Packed 369 r0369Den 0 768 768 698 1365 r0369Part0 r0369Part1
private theorem r0369S1536N1172 : Budget r0369Packed 369 r0369Den 1536 1172 1425 := @join r0369Packed 369 r0369Den 1536 768 404 1400 25 r0369Part2 r0369Part3
private theorem r0369S0N2708 : Budget r0369Packed 369 r0369Den 0 2708 3488 := @join r0369Packed 369 r0369Den 0 1536 1172 2063 1425 r0369S0N1536 r0369S1536N1172
theorem r0369 : (∑ j : Row, |coeff 369 j|) ≤ 8/10^11 :=
  close_row 369 (p:=r0369Packed) (d:=r0369Den) (b:=3488) r0369Bits r0369Scale (by decide) r0369S0N2708
#print axioms r0369
end HopfSpec.MixedReport.FrozenRows.RowBatch
