import Round2uBatch2238P0
import Round2uBatch2238P1
import Round2uBatch2238P2
import Round2uBatch2238P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2238S0N1536 : Budget r2238Packed 2238 r2238Den 0 1536 96 := @join r2238Packed 2238 r2238Den 0 768 768 48 48 r2238Part0 r2238Part1
private theorem r2238S1536N1172 : Budget r2238Packed 2238 r2238Den 1536 1172 275 := @join r2238Packed 2238 r2238Den 1536 768 404 210 65 r2238Part2 r2238Part3
private theorem r2238S0N2708 : Budget r2238Packed 2238 r2238Den 0 2708 371 := @join r2238Packed 2238 r2238Den 0 1536 1172 96 275 r2238S0N1536 r2238S1536N1172
theorem r2238 : (∑ j : Row, |coeff 2238 j|) ≤ 8/10^11 :=
  close_row 2238 (p:=r2238Packed) (d:=r2238Den) (b:=371) r2238Bits r2238Scale (by decide) r2238S0N2708
#print axioms r2238
end HopfSpec.MixedReport.FrozenRows.RowBatch
