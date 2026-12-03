import Round2uBatch0222P0
import Round2uBatch0222P1
import Round2uBatch0222P2
import Round2uBatch0222P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0222S0N1536 : Budget r0222Packed 222 r0222Den 0 1536 3976 := @join r0222Packed 222 r0222Den 0 768 768 1695 2281 r0222Part0 r0222Part1
private theorem r0222S1536N1172 : Budget r0222Packed 222 r0222Den 1536 1172 2463 := @join r0222Packed 222 r0222Den 1536 768 404 2438 25 r0222Part2 r0222Part3
private theorem r0222S0N2708 : Budget r0222Packed 222 r0222Den 0 2708 6439 := @join r0222Packed 222 r0222Den 0 1536 1172 3976 2463 r0222S0N1536 r0222S1536N1172
theorem r0222 : (∑ j : Row, |coeff 222 j|) ≤ 8/10^11 :=
  close_row 222 (p:=r0222Packed) (d:=r0222Den) (b:=6439) r0222Bits r0222Scale (by decide) r0222S0N2708
#print axioms r0222
end HopfSpec.MixedReport.FrozenRows.RowBatch
