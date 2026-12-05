import Round2uBatch2298P0
import Round2uBatch2298P1
import Round2uBatch2298P2
import Round2uBatch2298P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2298S0N1536 : Budget r2298Packed 2298 r2298Den 0 1536 96 := @join r2298Packed 2298 r2298Den 0 768 768 48 48 r2298Part0 r2298Part1
private theorem r2298S1536N1172 : Budget r2298Packed 2298 r2298Den 1536 1172 362 := @join r2298Packed 2298 r2298Den 1536 768 404 100 262 r2298Part2 r2298Part3
private theorem r2298S0N2708 : Budget r2298Packed 2298 r2298Den 0 2708 458 := @join r2298Packed 2298 r2298Den 0 1536 1172 96 362 r2298S0N1536 r2298S1536N1172
theorem r2298 : (∑ j : Row, |coeff 2298 j|) ≤ 8/10^11 :=
  close_row 2298 (p:=r2298Packed) (d:=r2298Den) (b:=458) r2298Bits r2298Scale (by decide) r2298S0N2708
#print axioms r2298
end HopfSpec.MixedReport.FrozenRows.RowBatch
