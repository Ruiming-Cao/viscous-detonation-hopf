import Round2uBatch0997P0
import Round2uBatch0997P1
import Round2uBatch0997P2
import Round2uBatch0997P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0997S0N1536 : Budget r0997Packed 997 r0997Den 0 1536 1044 := @join r0997Packed 997 r0997Den 0 768 768 48 996 r0997Part0 r0997Part1
private theorem r0997S1536N1172 : Budget r0997Packed 997 r0997Den 1536 1172 1291 := @join r0997Packed 997 r0997Den 1536 768 404 1266 25 r0997Part2 r0997Part3
private theorem r0997S0N2708 : Budget r0997Packed 997 r0997Den 0 2708 2335 := @join r0997Packed 997 r0997Den 0 1536 1172 1044 1291 r0997S0N1536 r0997S1536N1172
theorem r0997 : (∑ j : Row, |coeff 997 j|) ≤ 8/10^11 :=
  close_row 997 (p:=r0997Packed) (d:=r0997Den) (b:=2335) r0997Bits r0997Scale (by decide) r0997S0N2708
#print axioms r0997
end HopfSpec.MixedReport.FrozenRows.RowBatch
