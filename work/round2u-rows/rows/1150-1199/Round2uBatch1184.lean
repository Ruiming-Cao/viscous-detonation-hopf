import Round2uBatch1184P0
import Round2uBatch1184P1
import Round2uBatch1184P2
import Round2uBatch1184P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1184S0N1536 : Budget r1184Packed 1184 r1184Den 0 1536 370 := @join r1184Packed 1184 r1184Den 0 768 768 48 322 r1184Part0 r1184Part1
private theorem r1184S1536N1172 : Budget r1184Packed 1184 r1184Den 1536 1172 591 := @join r1184Packed 1184 r1184Den 1536 768 404 566 25 r1184Part2 r1184Part3
private theorem r1184S0N2708 : Budget r1184Packed 1184 r1184Den 0 2708 961 := @join r1184Packed 1184 r1184Den 0 1536 1172 370 591 r1184S0N1536 r1184S1536N1172
theorem r1184 : (∑ j : Row, |coeff 1184 j|) ≤ 8/10^11 :=
  close_row 1184 (p:=r1184Packed) (d:=r1184Den) (b:=961) r1184Bits r1184Scale (by decide) r1184S0N2708
#print axioms r1184
end HopfSpec.MixedReport.FrozenRows.RowBatch
