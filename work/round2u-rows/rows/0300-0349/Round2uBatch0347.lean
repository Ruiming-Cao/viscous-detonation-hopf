import Round2uBatch0347P0
import Round2uBatch0347P1
import Round2uBatch0347P2
import Round2uBatch0347P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0347S0N1536 : Budget r0347Packed 347 r0347Den 0 1536 1205 := @join r0347Packed 347 r0347Den 0 768 768 464 741 r0347Part0 r0347Part1
private theorem r0347S1536N1172 : Budget r0347Packed 347 r0347Den 1536 1172 775 := @join r0347Packed 347 r0347Den 1536 768 404 750 25 r0347Part2 r0347Part3
private theorem r0347S0N2708 : Budget r0347Packed 347 r0347Den 0 2708 1980 := @join r0347Packed 347 r0347Den 0 1536 1172 1205 775 r0347S0N1536 r0347S1536N1172
theorem r0347 : (∑ j : Row, |coeff 347 j|) ≤ 8/10^11 :=
  close_row 347 (p:=r0347Packed) (d:=r0347Den) (b:=1980) r0347Bits r0347Scale (by decide) r0347S0N2708
#print axioms r0347
end HopfSpec.MixedReport.FrozenRows.RowBatch
