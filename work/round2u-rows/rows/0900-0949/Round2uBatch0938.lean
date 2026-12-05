import Round2uBatch0938P0
import Round2uBatch0938P1
import Round2uBatch0938P2
import Round2uBatch0938P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0938S0N1536 : Budget r0938Packed 938 r0938Den 0 1536 2053 := @join r0938Packed 938 r0938Den 0 768 768 48 2005 r0938Part0 r0938Part1
private theorem r0938S1536N1172 : Budget r0938Packed 938 r0938Den 1536 1172 2450 := @join r0938Packed 938 r0938Den 1536 768 404 2424 26 r0938Part2 r0938Part3
private theorem r0938S0N2708 : Budget r0938Packed 938 r0938Den 0 2708 4503 := @join r0938Packed 938 r0938Den 0 1536 1172 2053 2450 r0938S0N1536 r0938S1536N1172
theorem r0938 : (∑ j : Row, |coeff 938 j|) ≤ 8/10^11 :=
  close_row 938 (p:=r0938Packed) (d:=r0938Den) (b:=4503) r0938Bits r0938Scale (by decide) r0938S0N2708
#print axioms r0938
end HopfSpec.MixedReport.FrozenRows.RowBatch
