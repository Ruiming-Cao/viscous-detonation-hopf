import Round2uBatch0870P0
import Round2uBatch0870P1
import Round2uBatch0870P2
import Round2uBatch0870P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0870S0N1536 : Budget r0870Packed 870 r0870Den 0 1536 2227 := @join r0870Packed 870 r0870Den 0 768 768 48 2179 r0870Part0 r0870Part1
private theorem r0870S1536N1172 : Budget r0870Packed 870 r0870Den 1536 1172 2274 := @join r0870Packed 870 r0870Den 1536 768 404 2248 26 r0870Part2 r0870Part3
private theorem r0870S0N2708 : Budget r0870Packed 870 r0870Den 0 2708 4501 := @join r0870Packed 870 r0870Den 0 1536 1172 2227 2274 r0870S0N1536 r0870S1536N1172
theorem r0870 : (∑ j : Row, |coeff 870 j|) ≤ 8/10^11 :=
  close_row 870 (p:=r0870Packed) (d:=r0870Den) (b:=4501) r0870Bits r0870Scale (by decide) r0870S0N2708
#print axioms r0870
end HopfSpec.MixedReport.FrozenRows.RowBatch
