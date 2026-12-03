import Round2uBatch0666P0
import Round2uBatch0666P1
import Round2uBatch0666P2
import Round2uBatch0666P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0666S0N1536 : Budget r0666Packed 666 r0666Den 0 1536 2698 := @join r0666Packed 666 r0666Den 0 768 768 356 2342 r0666Part0 r0666Part1
private theorem r0666S1536N1172 : Budget r0666Packed 666 r0666Den 1536 1172 2373 := @join r0666Packed 666 r0666Den 1536 768 404 2348 25 r0666Part2 r0666Part3
private theorem r0666S0N2708 : Budget r0666Packed 666 r0666Den 0 2708 5071 := @join r0666Packed 666 r0666Den 0 1536 1172 2698 2373 r0666S0N1536 r0666S1536N1172
theorem r0666 : (∑ j : Row, |coeff 666 j|) ≤ 8/10^11 :=
  close_row 666 (p:=r0666Packed) (d:=r0666Den) (b:=5071) r0666Bits r0666Scale (by decide) r0666S0N2708
#print axioms r0666
end HopfSpec.MixedReport.FrozenRows.RowBatch
