import Round2uBatch2508P0
import Round2uBatch2508P1
import Round2uBatch2508P2
import Round2uBatch2508P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2508S0N1536 : Budget r2508Packed 2508 r2508Den 0 1536 96 := @join r2508Packed 2508 r2508Den 0 768 768 48 48 r2508Part0 r2508Part1
private theorem r2508S1536N1172 : Budget r2508Packed 2508 r2508Den 1536 1172 1082 := @join r2508Packed 2508 r2508Den 1536 768 404 48 1034 r2508Part2 r2508Part3
private theorem r2508S0N2708 : Budget r2508Packed 2508 r2508Den 0 2708 1178 := @join r2508Packed 2508 r2508Den 0 1536 1172 96 1082 r2508S0N1536 r2508S1536N1172
theorem r2508 : (∑ j : Row, |coeff 2508 j|) ≤ 8/10^11 :=
  close_row 2508 (p:=r2508Packed) (d:=r2508Den) (b:=1178) r2508Bits r2508Scale (by decide) r2508S0N2708
#print axioms r2508
end HopfSpec.MixedReport.FrozenRows.RowBatch
