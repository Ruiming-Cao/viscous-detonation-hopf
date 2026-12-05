import Round2uBatch1502P0
import Round2uBatch1502P1
import Round2uBatch1502P2
import Round2uBatch1502P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1502S0N1536 : Budget r1502Packed 1502 r1502Den 0 1536 222 := @join r1502Packed 1502 r1502Den 0 768 768 48 174 r1502Part0 r1502Part1
private theorem r1502S1536N1172 : Budget r1502Packed 1502 r1502Den 1536 1172 2308 := @join r1502Packed 1502 r1502Den 1536 768 404 2283 25 r1502Part2 r1502Part3
private theorem r1502S0N2708 : Budget r1502Packed 1502 r1502Den 0 2708 2530 := @join r1502Packed 1502 r1502Den 0 1536 1172 222 2308 r1502S0N1536 r1502S1536N1172
theorem r1502 : (∑ j : Row, |coeff 1502 j|) ≤ 8/10^11 :=
  close_row 1502 (p:=r1502Packed) (d:=r1502Den) (b:=2530) r1502Bits r1502Scale (by decide) r1502S0N2708
#print axioms r1502
end HopfSpec.MixedReport.FrozenRows.RowBatch
