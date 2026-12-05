import Round2uBatch2324P0
import Round2uBatch2324P1
import Round2uBatch2324P2
import Round2uBatch2324P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2324S0N1536 : Budget r2324Packed 2324 r2324Den 0 1536 96 := @join r2324Packed 2324 r2324Den 0 768 768 48 48 r2324Part0 r2324Part1
private theorem r2324S1536N1172 : Budget r2324Packed 2324 r2324Den 1536 1172 165 := @join r2324Packed 2324 r2324Den 1536 768 404 48 117 r2324Part2 r2324Part3
private theorem r2324S0N2708 : Budget r2324Packed 2324 r2324Den 0 2708 261 := @join r2324Packed 2324 r2324Den 0 1536 1172 96 165 r2324S0N1536 r2324S1536N1172
theorem r2324 : (∑ j : Row, |coeff 2324 j|) ≤ 8/10^11 :=
  close_row 2324 (p:=r2324Packed) (d:=r2324Den) (b:=261) r2324Bits r2324Scale (by decide) r2324S0N2708
#print axioms r2324
end HopfSpec.MixedReport.FrozenRows.RowBatch
