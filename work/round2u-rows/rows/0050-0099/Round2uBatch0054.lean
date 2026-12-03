import Round2uBatch0054P0
import Round2uBatch0054P1
import Round2uBatch0054P2
import Round2uBatch0054P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0054S0N1536 : Budget r0054Packed 54 r0054Den 0 1536 4577 := @join r0054Packed 54 r0054Den 0 768 768 2176 2401 r0054Part0 r0054Part1
private theorem r0054S1536N1172 : Budget r0054Packed 54 r0054Den 1536 1172 2220 := @join r0054Packed 54 r0054Den 1536 768 404 2193 27 r0054Part2 r0054Part3
private theorem r0054S0N2708 : Budget r0054Packed 54 r0054Den 0 2708 6797 := @join r0054Packed 54 r0054Den 0 1536 1172 4577 2220 r0054S0N1536 r0054S1536N1172
theorem r0054 : (∑ j : Row, |coeff 54 j|) ≤ 8/10^11 :=
  close_row 54 (p:=r0054Packed) (d:=r0054Den) (b:=6797) r0054Bits r0054Scale (by decide) r0054S0N2708
#print axioms r0054
end HopfSpec.MixedReport.FrozenRows.RowBatch
