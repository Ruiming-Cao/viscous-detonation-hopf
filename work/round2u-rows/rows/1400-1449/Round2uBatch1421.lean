import Round2uBatch1421P0
import Round2uBatch1421P1
import Round2uBatch1421P2
import Round2uBatch1421P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1421S0N1536 : Budget r1421Packed 1421 r1421Den 0 1536 296 := @join r1421Packed 1421 r1421Den 0 768 768 48 248 r1421Part0 r1421Part1
private theorem r1421S1536N1172 : Budget r1421Packed 1421 r1421Den 1536 1172 1355 := @join r1421Packed 1421 r1421Den 1536 768 404 1330 25 r1421Part2 r1421Part3
private theorem r1421S0N2708 : Budget r1421Packed 1421 r1421Den 0 2708 1651 := @join r1421Packed 1421 r1421Den 0 1536 1172 296 1355 r1421S0N1536 r1421S1536N1172
theorem r1421 : (∑ j : Row, |coeff 1421 j|) ≤ 8/10^11 :=
  close_row 1421 (p:=r1421Packed) (d:=r1421Den) (b:=1651) r1421Bits r1421Scale (by decide) r1421S0N2708
#print axioms r1421
end HopfSpec.MixedReport.FrozenRows.RowBatch
