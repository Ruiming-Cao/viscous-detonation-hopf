import Round2uBatch2230P0
import Round2uBatch2230P1
import Round2uBatch2230P2
import Round2uBatch2230P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2230S0N1536 : Budget r2230Packed 2230 r2230Den 0 1536 96 := @join r2230Packed 2230 r2230Den 0 768 768 48 48 r2230Part0 r2230Part1
private theorem r2230S1536N1172 : Budget r2230Packed 2230 r2230Den 1536 1172 258 := @join r2230Packed 2230 r2230Den 1536 768 404 213 45 r2230Part2 r2230Part3
private theorem r2230S0N2708 : Budget r2230Packed 2230 r2230Den 0 2708 354 := @join r2230Packed 2230 r2230Den 0 1536 1172 96 258 r2230S0N1536 r2230S1536N1172
theorem r2230 : (∑ j : Row, |coeff 2230 j|) ≤ 8/10^11 :=
  close_row 2230 (p:=r2230Packed) (d:=r2230Den) (b:=354) r2230Bits r2230Scale (by decide) r2230S0N2708
#print axioms r2230
end HopfSpec.MixedReport.FrozenRows.RowBatch
