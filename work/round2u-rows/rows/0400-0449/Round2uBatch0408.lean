import Round2uBatch0408P0
import Round2uBatch0408P1
import Round2uBatch0408P2
import Round2uBatch0408P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0408S0N1536 : Budget r0408Packed 408 r0408Den 0 1536 857 := @join r0408Packed 408 r0408Den 0 768 768 288 569 r0408Part0 r0408Part1
private theorem r0408S1536N1172 : Budget r0408Packed 408 r0408Den 1536 1172 602 := @join r0408Packed 408 r0408Den 1536 768 404 577 25 r0408Part2 r0408Part3
private theorem r0408S0N2708 : Budget r0408Packed 408 r0408Den 0 2708 1459 := @join r0408Packed 408 r0408Den 0 1536 1172 857 602 r0408S0N1536 r0408S1536N1172
theorem r0408 : (∑ j : Row, |coeff 408 j|) ≤ 8/10^11 :=
  close_row 408 (p:=r0408Packed) (d:=r0408Den) (b:=1459) r0408Bits r0408Scale (by decide) r0408S0N2708
#print axioms r0408
end HopfSpec.MixedReport.FrozenRows.RowBatch
