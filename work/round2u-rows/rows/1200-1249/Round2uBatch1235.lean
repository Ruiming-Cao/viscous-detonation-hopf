import Round2uBatch1235P0
import Round2uBatch1235P1
import Round2uBatch1235P2
import Round2uBatch1235P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1235S0N1536 : Budget r1235Packed 1235 r1235Den 0 1536 467 := @join r1235Packed 1235 r1235Den 0 768 768 48 419 r1235Part0 r1235Part1
private theorem r1235S1536N1172 : Budget r1235Packed 1235 r1235Den 1536 1172 786 := @join r1235Packed 1235 r1235Den 1536 768 404 761 25 r1235Part2 r1235Part3
private theorem r1235S0N2708 : Budget r1235Packed 1235 r1235Den 0 2708 1253 := @join r1235Packed 1235 r1235Den 0 1536 1172 467 786 r1235S0N1536 r1235S1536N1172
theorem r1235 : (∑ j : Row, |coeff 1235 j|) ≤ 8/10^11 :=
  close_row 1235 (p:=r1235Packed) (d:=r1235Den) (b:=1253) r1235Bits r1235Scale (by decide) r1235S0N2708
#print axioms r1235
end HopfSpec.MixedReport.FrozenRows.RowBatch
