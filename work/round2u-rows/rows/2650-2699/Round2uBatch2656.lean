import Round2uBatch2656P0
import Round2uBatch2656P1
import Round2uBatch2656P2
import Round2uBatch2656P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2656S0N1536 : Budget r2656Packed 2656 r2656Den 0 1536 96 := @join r2656Packed 2656 r2656Den 0 768 768 48 48 r2656Part0 r2656Part1
private theorem r2656S1536N1172 : Budget r2656Packed 2656 r2656Den 1536 1172 385 := @join r2656Packed 2656 r2656Den 1536 768 404 48 337 r2656Part2 r2656Part3
private theorem r2656S0N2708 : Budget r2656Packed 2656 r2656Den 0 2708 481 := @join r2656Packed 2656 r2656Den 0 1536 1172 96 385 r2656S0N1536 r2656S1536N1172
theorem r2656 : (∑ j : Row, |coeff 2656 j|) ≤ 8/10^11 :=
  close_row 2656 (p:=r2656Packed) (d:=r2656Den) (b:=481) r2656Bits r2656Scale (by decide) r2656S0N2708
#print axioms r2656
end HopfSpec.MixedReport.FrozenRows.RowBatch
