import Round2uBatch1337P0
import Round2uBatch1337P1
import Round2uBatch1337P2
import Round2uBatch1337P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1337S0N1536 : Budget r1337Packed 1337 r1337Den 0 1536 479 := @join r1337Packed 1337 r1337Den 0 768 768 48 431 r1337Part0 r1337Part1
private theorem r1337S1536N1172 : Budget r1337Packed 1337 r1337Den 1536 1172 1423 := @join r1337Packed 1337 r1337Den 1536 768 404 1398 25 r1337Part2 r1337Part3
private theorem r1337S0N2708 : Budget r1337Packed 1337 r1337Den 0 2708 1902 := @join r1337Packed 1337 r1337Den 0 1536 1172 479 1423 r1337S0N1536 r1337S1536N1172
theorem r1337 : (∑ j : Row, |coeff 1337 j|) ≤ 8/10^11 :=
  close_row 1337 (p:=r1337Packed) (d:=r1337Den) (b:=1902) r1337Bits r1337Scale (by decide) r1337S0N2708
#print axioms r1337
end HopfSpec.MixedReport.FrozenRows.RowBatch
