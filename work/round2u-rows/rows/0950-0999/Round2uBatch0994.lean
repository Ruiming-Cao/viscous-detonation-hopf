import Round2uBatch0994P0
import Round2uBatch0994P1
import Round2uBatch0994P2
import Round2uBatch0994P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0994S0N1536 : Budget r0994Packed 994 r0994Den 0 1536 1766 := @join r0994Packed 994 r0994Den 0 768 768 48 1718 r0994Part0 r0994Part1
private theorem r0994S1536N1172 : Budget r0994Packed 994 r0994Den 1536 1172 2536 := @join r0994Packed 994 r0994Den 1536 768 404 2511 25 r0994Part2 r0994Part3
private theorem r0994S0N2708 : Budget r0994Packed 994 r0994Den 0 2708 4302 := @join r0994Packed 994 r0994Den 0 1536 1172 1766 2536 r0994S0N1536 r0994S1536N1172
theorem r0994 : (∑ j : Row, |coeff 994 j|) ≤ 8/10^11 :=
  close_row 994 (p:=r0994Packed) (d:=r0994Den) (b:=4302) r0994Bits r0994Scale (by decide) r0994S0N2708
#print axioms r0994
end HopfSpec.MixedReport.FrozenRows.RowBatch
