import Round2uBatch0494P0
import Round2uBatch0494P1
import Round2uBatch0494P2
import Round2uBatch0494P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0494S0N1536 : Budget r0494Packed 494 r0494Den 0 1536 3271 := @join r0494Packed 494 r0494Den 0 768 768 878 2393 r0494Part0 r0494Part1
private theorem r0494S1536N1172 : Budget r0494Packed 494 r0494Den 1536 1172 2339 := @join r0494Packed 494 r0494Den 1536 768 404 2314 25 r0494Part2 r0494Part3
private theorem r0494S0N2708 : Budget r0494Packed 494 r0494Den 0 2708 5610 := @join r0494Packed 494 r0494Den 0 1536 1172 3271 2339 r0494S0N1536 r0494S1536N1172
theorem r0494 : (∑ j : Row, |coeff 494 j|) ≤ 8/10^11 :=
  close_row 494 (p:=r0494Packed) (d:=r0494Den) (b:=5610) r0494Bits r0494Scale (by decide) r0494S0N2708
#print axioms r0494
end HopfSpec.MixedReport.FrozenRows.RowBatch
