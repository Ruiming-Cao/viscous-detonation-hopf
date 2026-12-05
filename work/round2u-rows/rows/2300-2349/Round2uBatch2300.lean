import Round2uBatch2300P0
import Round2uBatch2300P1
import Round2uBatch2300P2
import Round2uBatch2300P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2300S0N1536 : Budget r2300Packed 2300 r2300Den 0 1536 96 := @join r2300Packed 2300 r2300Den 0 768 768 48 48 r2300Part0 r2300Part1
private theorem r2300S1536N1172 : Budget r2300Packed 2300 r2300Den 1536 1172 119 := @join r2300Packed 2300 r2300Den 1536 768 404 51 68 r2300Part2 r2300Part3
private theorem r2300S0N2708 : Budget r2300Packed 2300 r2300Den 0 2708 215 := @join r2300Packed 2300 r2300Den 0 1536 1172 96 119 r2300S0N1536 r2300S1536N1172
theorem r2300 : (∑ j : Row, |coeff 2300 j|) ≤ 8/10^11 :=
  close_row 2300 (p:=r2300Packed) (d:=r2300Den) (b:=215) r2300Bits r2300Scale (by decide) r2300S0N2708
#print axioms r2300
end HopfSpec.MixedReport.FrozenRows.RowBatch
