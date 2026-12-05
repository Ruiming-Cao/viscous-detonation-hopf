import Round2uBatch1977P0
import Round2uBatch1977P1
import Round2uBatch1977P2
import Round2uBatch1977P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1977S0N1536 : Budget r1977Packed 1977 r1977Den 0 1536 96 := @join r1977Packed 1977 r1977Den 0 768 768 48 48 r1977Part0 r1977Part1
private theorem r1977S1536N1172 : Budget r1977Packed 1977 r1977Den 1536 1172 501 := @join r1977Packed 1977 r1977Den 1536 768 404 476 25 r1977Part2 r1977Part3
private theorem r1977S0N2708 : Budget r1977Packed 1977 r1977Den 0 2708 597 := @join r1977Packed 1977 r1977Den 0 1536 1172 96 501 r1977S0N1536 r1977S1536N1172
theorem r1977 : (∑ j : Row, |coeff 1977 j|) ≤ 8/10^11 :=
  close_row 1977 (p:=r1977Packed) (d:=r1977Den) (b:=597) r1977Bits r1977Scale (by decide) r1977S0N2708
#print axioms r1977
end HopfSpec.MixedReport.FrozenRows.RowBatch
