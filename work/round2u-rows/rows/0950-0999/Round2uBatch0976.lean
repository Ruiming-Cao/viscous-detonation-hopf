import Round2uBatch0976P0
import Round2uBatch0976P1
import Round2uBatch0976P2
import Round2uBatch0976P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0976S0N1536 : Budget r0976Packed 976 r0976Den 0 1536 501 := @join r0976Packed 976 r0976Den 0 768 768 48 453 r0976Part0 r0976Part1
private theorem r0976S1536N1172 : Budget r0976Packed 976 r0976Den 1536 1172 613 := @join r0976Packed 976 r0976Den 1536 768 404 588 25 r0976Part2 r0976Part3
private theorem r0976S0N2708 : Budget r0976Packed 976 r0976Den 0 2708 1114 := @join r0976Packed 976 r0976Den 0 1536 1172 501 613 r0976S0N1536 r0976S1536N1172
theorem r0976 : (∑ j : Row, |coeff 976 j|) ≤ 8/10^11 :=
  close_row 976 (p:=r0976Packed) (d:=r0976Den) (b:=1114) r0976Bits r0976Scale (by decide) r0976S0N2708
#print axioms r0976
end HopfSpec.MixedReport.FrozenRows.RowBatch
