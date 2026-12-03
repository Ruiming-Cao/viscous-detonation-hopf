import Round2uBatch0470P0
import Round2uBatch0470P1
import Round2uBatch0470P2
import Round2uBatch0470P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0470S0N1536 : Budget r0470Packed 470 r0470Den 0 1536 3104 := @join r0470Packed 470 r0470Den 0 768 768 936 2168 r0470Part0 r0470Part1
private theorem r0470S1536N1172 : Budget r0470Packed 470 r0470Den 1536 1172 2398 := @join r0470Packed 470 r0470Den 1536 768 404 2372 26 r0470Part2 r0470Part3
private theorem r0470S0N2708 : Budget r0470Packed 470 r0470Den 0 2708 5502 := @join r0470Packed 470 r0470Den 0 1536 1172 3104 2398 r0470S0N1536 r0470S1536N1172
theorem r0470 : (∑ j : Row, |coeff 470 j|) ≤ 8/10^11 :=
  close_row 470 (p:=r0470Packed) (d:=r0470Den) (b:=5502) r0470Bits r0470Scale (by decide) r0470S0N2708
#print axioms r0470
end HopfSpec.MixedReport.FrozenRows.RowBatch
