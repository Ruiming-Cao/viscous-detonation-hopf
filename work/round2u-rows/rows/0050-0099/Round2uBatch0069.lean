import Round2uBatch0069P0
import Round2uBatch0069P1
import Round2uBatch0069P2
import Round2uBatch0069P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0069S0N1536 : Budget r0069Packed 69 r0069Den 0 1536 2484 := @join r0069Packed 69 r0069Den 0 768 768 1161 1323 r0069Part0 r0069Part1
private theorem r0069S1536N1172 : Budget r0069Packed 69 r0069Den 1536 1172 1536 := @join r0069Packed 69 r0069Den 1536 768 404 1511 25 r0069Part2 r0069Part3
private theorem r0069S0N2708 : Budget r0069Packed 69 r0069Den 0 2708 4020 := @join r0069Packed 69 r0069Den 0 1536 1172 2484 1536 r0069S0N1536 r0069S1536N1172
theorem r0069 : (∑ j : Row, |coeff 69 j|) ≤ 8/10^11 :=
  close_row 69 (p:=r0069Packed) (d:=r0069Den) (b:=4020) r0069Bits r0069Scale (by decide) r0069S0N2708
#print axioms r0069
end HopfSpec.MixedReport.FrozenRows.RowBatch
