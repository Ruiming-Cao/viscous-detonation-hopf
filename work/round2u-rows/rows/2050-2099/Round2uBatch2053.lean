import Round2uBatch2053P0
import Round2uBatch2053P1
import Round2uBatch2053P2
import Round2uBatch2053P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2053S0N1536 : Budget r2053Packed 2053 r2053Den 0 1536 96 := @join r2053Packed 2053 r2053Den 0 768 768 48 48 r2053Part0 r2053Part1
private theorem r2053S1536N1172 : Budget r2053Packed 2053 r2053Den 1536 1172 398 := @join r2053Packed 2053 r2053Den 1536 768 404 373 25 r2053Part2 r2053Part3
private theorem r2053S0N2708 : Budget r2053Packed 2053 r2053Den 0 2708 494 := @join r2053Packed 2053 r2053Den 0 1536 1172 96 398 r2053S0N1536 r2053S1536N1172
theorem r2053 : (∑ j : Row, |coeff 2053 j|) ≤ 8/10^11 :=
  close_row 2053 (p:=r2053Packed) (d:=r2053Den) (b:=494) r2053Bits r2053Scale (by decide) r2053S0N2708
#print axioms r2053
end HopfSpec.MixedReport.FrozenRows.RowBatch
