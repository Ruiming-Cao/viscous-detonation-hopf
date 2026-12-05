import Round2uBatch1876P0
import Round2uBatch1876P1
import Round2uBatch1876P2
import Round2uBatch1876P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1876S0N1536 : Budget r1876Packed 1876 r1876Den 0 1536 96 := @join r1876Packed 1876 r1876Den 0 768 768 48 48 r1876Part0 r1876Part1
private theorem r1876S1536N1172 : Budget r1876Packed 1876 r1876Den 1536 1172 317 := @join r1876Packed 1876 r1876Den 1536 768 404 292 25 r1876Part2 r1876Part3
private theorem r1876S0N2708 : Budget r1876Packed 1876 r1876Den 0 2708 413 := @join r1876Packed 1876 r1876Den 0 1536 1172 96 317 r1876S0N1536 r1876S1536N1172
theorem r1876 : (∑ j : Row, |coeff 1876 j|) ≤ 8/10^11 :=
  close_row 1876 (p:=r1876Packed) (d:=r1876Den) (b:=413) r1876Bits r1876Scale (by decide) r1876S0N2708
#print axioms r1876
end HopfSpec.MixedReport.FrozenRows.RowBatch
