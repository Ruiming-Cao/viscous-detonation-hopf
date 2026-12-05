import Round2uBatch0852P0
import Round2uBatch0852P1
import Round2uBatch0852P2
import Round2uBatch0852P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0852S0N1536 : Budget r0852Packed 852 r0852Den 0 1536 550 := @join r0852Packed 852 r0852Den 0 768 768 48 502 r0852Part0 r0852Part1
private theorem r0852S1536N1172 : Budget r0852Packed 852 r0852Den 1536 1172 616 := @join r0852Packed 852 r0852Den 1536 768 404 591 25 r0852Part2 r0852Part3
private theorem r0852S0N2708 : Budget r0852Packed 852 r0852Den 0 2708 1166 := @join r0852Packed 852 r0852Den 0 1536 1172 550 616 r0852S0N1536 r0852S1536N1172
theorem r0852 : (∑ j : Row, |coeff 852 j|) ≤ 8/10^11 :=
  close_row 852 (p:=r0852Packed) (d:=r0852Den) (b:=1166) r0852Bits r0852Scale (by decide) r0852S0N2708
#print axioms r0852
end HopfSpec.MixedReport.FrozenRows.RowBatch
