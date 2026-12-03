import Round2uBatch0000P0
import Round2uBatch0000P1
import Round2uBatch0000P2
import Round2uBatch0000P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0000S0N1536 : Budget r0000Packed 0 r0000Den 0 1536 2449 := @join r0000Packed 0 r0000Den 0 768 768 1184 1265 r0000Part0 r0000Part1
private theorem r0000S1536N1172 : Budget r0000Packed 0 r0000Den 1536 1172 1246 := @join r0000Packed 0 r0000Den 1536 768 404 1221 25 r0000Part2 r0000Part3
private theorem r0000S0N2708 : Budget r0000Packed 0 r0000Den 0 2708 3695 := @join r0000Packed 0 r0000Den 0 1536 1172 2449 1246 r0000S0N1536 r0000S1536N1172
theorem r0000 : (∑ j : Row, |coeff 0 j|) ≤ 8/10^11 :=
  close_row 0 (p:=r0000Packed) (d:=r0000Den) (b:=3695) r0000Bits r0000Scale (by decide) r0000S0N2708
#print axioms r0000
end HopfSpec.MixedReport.FrozenRows.RowBatch
