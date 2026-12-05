import Round2uBatch2257P0
import Round2uBatch2257P1
import Round2uBatch2257P2
import Round2uBatch2257P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2257S0N1536 : Budget r2257Packed 2257 r2257Den 0 1536 96 := @join r2257Packed 2257 r2257Den 0 768 768 48 48 r2257Part0 r2257Part1
private theorem r2257S1536N1172 : Budget r2257Packed 2257 r2257Den 1536 1172 197 := @join r2257Packed 2257 r2257Den 1536 768 404 137 60 r2257Part2 r2257Part3
private theorem r2257S0N2708 : Budget r2257Packed 2257 r2257Den 0 2708 293 := @join r2257Packed 2257 r2257Den 0 1536 1172 96 197 r2257S0N1536 r2257S1536N1172
theorem r2257 : (∑ j : Row, |coeff 2257 j|) ≤ 8/10^11 :=
  close_row 2257 (p:=r2257Packed) (d:=r2257Den) (b:=293) r2257Bits r2257Scale (by decide) r2257S0N2708
#print axioms r2257
end HopfSpec.MixedReport.FrozenRows.RowBatch
