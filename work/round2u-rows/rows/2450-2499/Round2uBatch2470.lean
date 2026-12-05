import Round2uBatch2470P0
import Round2uBatch2470P1
import Round2uBatch2470P2
import Round2uBatch2470P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2470S0N1536 : Budget r2470Packed 2470 r2470Den 0 1536 96 := @join r2470Packed 2470 r2470Den 0 768 768 48 48 r2470Part0 r2470Part1
private theorem r2470S1536N1172 : Budget r2470Packed 2470 r2470Den 1536 1172 5241 := @join r2470Packed 2470 r2470Den 1536 768 404 48 5193 r2470Part2 r2470Part3
private theorem r2470S0N2708 : Budget r2470Packed 2470 r2470Den 0 2708 5337 := @join r2470Packed 2470 r2470Den 0 1536 1172 96 5241 r2470S0N1536 r2470S1536N1172
theorem r2470 : (∑ j : Row, |coeff 2470 j|) ≤ 8/10^11 :=
  close_row 2470 (p:=r2470Packed) (d:=r2470Den) (b:=5337) r2470Bits r2470Scale (by decide) r2470S0N2708
#print axioms r2470
end HopfSpec.MixedReport.FrozenRows.RowBatch
