import Round2uBatch2524P0
import Round2uBatch2524P1
import Round2uBatch2524P2
import Round2uBatch2524P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2524S0N1536 : Budget r2524Packed 2524 r2524Den 0 1536 96 := @join r2524Packed 2524 r2524Den 0 768 768 48 48 r2524Part0 r2524Part1
private theorem r2524S1536N1172 : Budget r2524Packed 2524 r2524Den 1536 1172 1186 := @join r2524Packed 2524 r2524Den 1536 768 404 48 1138 r2524Part2 r2524Part3
private theorem r2524S0N2708 : Budget r2524Packed 2524 r2524Den 0 2708 1282 := @join r2524Packed 2524 r2524Den 0 1536 1172 96 1186 r2524S0N1536 r2524S1536N1172
theorem r2524 : (∑ j : Row, |coeff 2524 j|) ≤ 8/10^11 :=
  close_row 2524 (p:=r2524Packed) (d:=r2524Den) (b:=1282) r2524Bits r2524Scale (by decide) r2524S0N2708
#print axioms r2524
end HopfSpec.MixedReport.FrozenRows.RowBatch
