import Round2uBatch2466P0
import Round2uBatch2466P1
import Round2uBatch2466P2
import Round2uBatch2466P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2466S0N1536 : Budget r2466Packed 2466 r2466Den 0 1536 96 := @join r2466Packed 2466 r2466Den 0 768 768 48 48 r2466Part0 r2466Part1
private theorem r2466S1536N1172 : Budget r2466Packed 2466 r2466Den 1536 1172 5230 := @join r2466Packed 2466 r2466Den 1536 768 404 48 5182 r2466Part2 r2466Part3
private theorem r2466S0N2708 : Budget r2466Packed 2466 r2466Den 0 2708 5326 := @join r2466Packed 2466 r2466Den 0 1536 1172 96 5230 r2466S0N1536 r2466S1536N1172
theorem r2466 : (∑ j : Row, |coeff 2466 j|) ≤ 8/10^11 :=
  close_row 2466 (p:=r2466Packed) (d:=r2466Den) (b:=5326) r2466Bits r2466Scale (by decide) r2466S0N2708
#print axioms r2466
end HopfSpec.MixedReport.FrozenRows.RowBatch
