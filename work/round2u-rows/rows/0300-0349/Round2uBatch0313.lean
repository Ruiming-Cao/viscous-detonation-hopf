import Round2uBatch0313P0
import Round2uBatch0313P1
import Round2uBatch0313P2
import Round2uBatch0313P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0313S0N1536 : Budget r0313Packed 313 r0313Den 0 1536 2084 := @join r0313Packed 313 r0313Den 0 768 768 786 1298 r0313Part0 r0313Part1
private theorem r0313S1536N1172 : Budget r0313Packed 313 r0313Den 1536 1172 1378 := @join r0313Packed 313 r0313Den 1536 768 404 1353 25 r0313Part2 r0313Part3
private theorem r0313S0N2708 : Budget r0313Packed 313 r0313Den 0 2708 3462 := @join r0313Packed 313 r0313Den 0 1536 1172 2084 1378 r0313S0N1536 r0313S1536N1172
theorem r0313 : (∑ j : Row, |coeff 313 j|) ≤ 8/10^11 :=
  close_row 313 (p:=r0313Packed) (d:=r0313Den) (b:=3462) r0313Bits r0313Scale (by decide) r0313S0N2708
#print axioms r0313
end HopfSpec.MixedReport.FrozenRows.RowBatch
