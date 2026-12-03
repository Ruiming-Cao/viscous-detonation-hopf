import Round2uBatch0517P0
import Round2uBatch0517P1
import Round2uBatch0517P2
import Round2uBatch0517P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0517S0N1536 : Budget r0517Packed 517 r0517Den 0 1536 1827 := @join r0517Packed 517 r0517Den 0 768 768 479 1348 r0517Part0 r0517Part1
private theorem r0517S1536N1172 : Budget r0517Packed 517 r0517Den 1536 1172 1385 := @join r0517Packed 517 r0517Den 1536 768 404 1360 25 r0517Part2 r0517Part3
private theorem r0517S0N2708 : Budget r0517Packed 517 r0517Den 0 2708 3212 := @join r0517Packed 517 r0517Den 0 1536 1172 1827 1385 r0517S0N1536 r0517S1536N1172
theorem r0517 : (∑ j : Row, |coeff 517 j|) ≤ 8/10^11 :=
  close_row 517 (p:=r0517Packed) (d:=r0517Den) (b:=3212) r0517Bits r0517Scale (by decide) r0517S0N2708
#print axioms r0517
end HopfSpec.MixedReport.FrozenRows.RowBatch
