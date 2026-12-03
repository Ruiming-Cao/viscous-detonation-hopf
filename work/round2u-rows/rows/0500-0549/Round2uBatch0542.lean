import Round2uBatch0542P0
import Round2uBatch0542P1
import Round2uBatch0542P2
import Round2uBatch0542P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0542S0N1536 : Budget r0542Packed 542 r0542Den 0 1536 3095 := @join r0542Packed 542 r0542Den 0 768 768 737 2358 r0542Part0 r0542Part1
private theorem r0542S1536N1172 : Budget r0542Packed 542 r0542Den 1536 1172 2351 := @join r0542Packed 542 r0542Den 1536 768 404 2326 25 r0542Part2 r0542Part3
private theorem r0542S0N2708 : Budget r0542Packed 542 r0542Den 0 2708 5446 := @join r0542Packed 542 r0542Den 0 1536 1172 3095 2351 r0542S0N1536 r0542S1536N1172
theorem r0542 : (∑ j : Row, |coeff 542 j|) ≤ 8/10^11 :=
  close_row 542 (p:=r0542Packed) (d:=r0542Den) (b:=5446) r0542Bits r0542Scale (by decide) r0542S0N2708
#print axioms r0542
end HopfSpec.MixedReport.FrozenRows.RowBatch
