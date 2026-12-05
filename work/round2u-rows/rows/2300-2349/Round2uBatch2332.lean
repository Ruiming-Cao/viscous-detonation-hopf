import Round2uBatch2332P0
import Round2uBatch2332P1
import Round2uBatch2332P2
import Round2uBatch2332P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2332S0N1536 : Budget r2332Packed 2332 r2332Den 0 1536 96 := @join r2332Packed 2332 r2332Den 0 768 768 48 48 r2332Part0 r2332Part1
private theorem r2332S1536N1172 : Budget r2332Packed 2332 r2332Den 1536 1172 179 := @join r2332Packed 2332 r2332Den 1536 768 404 48 131 r2332Part2 r2332Part3
private theorem r2332S0N2708 : Budget r2332Packed 2332 r2332Den 0 2708 275 := @join r2332Packed 2332 r2332Den 0 1536 1172 96 179 r2332S0N1536 r2332S1536N1172
theorem r2332 : (∑ j : Row, |coeff 2332 j|) ≤ 8/10^11 :=
  close_row 2332 (p:=r2332Packed) (d:=r2332Den) (b:=275) r2332Bits r2332Scale (by decide) r2332S0N2708
#print axioms r2332
end HopfSpec.MixedReport.FrozenRows.RowBatch
