import Round2uBatch0030P0
import Round2uBatch0030P1
import Round2uBatch0030P2
import Round2uBatch0030P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0030S0N1536 : Budget r0030Packed 30 r0030Den 0 1536 4471 := @join r0030Packed 30 r0030Den 0 768 768 2230 2241 r0030Part0 r0030Part1
private theorem r0030S1536N1172 : Budget r0030Packed 30 r0030Den 1536 1172 2447 := @join r0030Packed 30 r0030Den 1536 768 404 2422 25 r0030Part2 r0030Part3
private theorem r0030S0N2708 : Budget r0030Packed 30 r0030Den 0 2708 6918 := @join r0030Packed 30 r0030Den 0 1536 1172 4471 2447 r0030S0N1536 r0030S1536N1172
theorem r0030 : (∑ j : Row, |coeff 30 j|) ≤ 8/10^11 :=
  close_row 30 (p:=r0030Packed) (d:=r0030Den) (b:=6918) r0030Bits r0030Scale (by decide) r0030S0N2708
#print axioms r0030
end HopfSpec.MixedReport.FrozenRows.RowBatch
