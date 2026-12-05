import Round2uBatch2366P0
import Round2uBatch2366P1
import Round2uBatch2366P2
import Round2uBatch2366P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2366S0N1536 : Budget r2366Packed 2366 r2366Den 0 1536 96 := @join r2366Packed 2366 r2366Den 0 768 768 48 48 r2366Part0 r2366Part1
private theorem r2366S1536N1172 : Budget r2366Packed 2366 r2366Den 1536 1172 1064 := @join r2366Packed 2366 r2366Den 1536 768 404 48 1016 r2366Part2 r2366Part3
private theorem r2366S0N2708 : Budget r2366Packed 2366 r2366Den 0 2708 1160 := @join r2366Packed 2366 r2366Den 0 1536 1172 96 1064 r2366S0N1536 r2366S1536N1172
theorem r2366 : (∑ j : Row, |coeff 2366 j|) ≤ 8/10^11 :=
  close_row 2366 (p:=r2366Packed) (d:=r2366Den) (b:=1160) r2366Bits r2366Scale (by decide) r2366S0N2708
#print axioms r2366
end HopfSpec.MixedReport.FrozenRows.RowBatch
