import Round2uBatch0314P0
import Round2uBatch0314P1
import Round2uBatch0314P2
import Round2uBatch0314P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0314S0N1536 : Budget r0314Packed 314 r0314Den 0 1536 3772 := @join r0314Packed 314 r0314Den 0 768 768 1386 2386 r0314Part0 r0314Part1
private theorem r0314S1536N1172 : Budget r0314Packed 314 r0314Den 1536 1172 2229 := @join r0314Packed 314 r0314Den 1536 768 404 2204 25 r0314Part2 r0314Part3
private theorem r0314S0N2708 : Budget r0314Packed 314 r0314Den 0 2708 6001 := @join r0314Packed 314 r0314Den 0 1536 1172 3772 2229 r0314S0N1536 r0314S1536N1172
theorem r0314 : (∑ j : Row, |coeff 314 j|) ≤ 8/10^11 :=
  close_row 314 (p:=r0314Packed) (d:=r0314Den) (b:=6001) r0314Bits r0314Scale (by decide) r0314S0N2708
#print axioms r0314
end HopfSpec.MixedReport.FrozenRows.RowBatch
