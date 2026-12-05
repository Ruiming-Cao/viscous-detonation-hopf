import Round2uBatch2314P0
import Round2uBatch2314P1
import Round2uBatch2314P2
import Round2uBatch2314P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2314S0N1536 : Budget r2314Packed 2314 r2314Den 0 1536 96 := @join r2314Packed 2314 r2314Den 0 768 768 48 48 r2314Part0 r2314Part1
private theorem r2314S1536N1172 : Budget r2314Packed 2314 r2314Den 1536 1172 395 := @join r2314Packed 2314 r2314Den 1536 768 404 53 342 r2314Part2 r2314Part3
private theorem r2314S0N2708 : Budget r2314Packed 2314 r2314Den 0 2708 491 := @join r2314Packed 2314 r2314Den 0 1536 1172 96 395 r2314S0N1536 r2314S1536N1172
theorem r2314 : (∑ j : Row, |coeff 2314 j|) ≤ 8/10^11 :=
  close_row 2314 (p:=r2314Packed) (d:=r2314Den) (b:=491) r2314Bits r2314Scale (by decide) r2314S0N2708
#print axioms r2314
end HopfSpec.MixedReport.FrozenRows.RowBatch
