import Round2uBatch0456P0
import Round2uBatch0456P1
import Round2uBatch0456P2
import Round2uBatch0456P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0456S0N1536 : Budget r0456Packed 456 r0456Den 0 1536 815 := @join r0456Packed 456 r0456Den 0 768 768 259 556 r0456Part0 r0456Part1
private theorem r0456S1536N1172 : Budget r0456Packed 456 r0456Den 1536 1172 618 := @join r0456Packed 456 r0456Den 1536 768 404 593 25 r0456Part2 r0456Part3
private theorem r0456S0N2708 : Budget r0456Packed 456 r0456Den 0 2708 1433 := @join r0456Packed 456 r0456Den 0 1536 1172 815 618 r0456S0N1536 r0456S1536N1172
theorem r0456 : (∑ j : Row, |coeff 456 j|) ≤ 8/10^11 :=
  close_row 456 (p:=r0456Packed) (d:=r0456Den) (b:=1433) r0456Bits r0456Scale (by decide) r0456S0N2708
#print axioms r0456
end HopfSpec.MixedReport.FrozenRows.RowBatch
