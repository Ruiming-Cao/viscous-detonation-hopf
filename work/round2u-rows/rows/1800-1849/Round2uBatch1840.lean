import Round2uBatch1840P0
import Round2uBatch1840P1
import Round2uBatch1840P2
import Round2uBatch1840P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1840S0N1536 : Budget r1840Packed 1840 r1840Den 0 1536 96 := @join r1840Packed 1840 r1840Den 0 768 768 48 48 r1840Part0 r1840Part1
private theorem r1840S1536N1172 : Budget r1840Packed 1840 r1840Den 1536 1172 370 := @join r1840Packed 1840 r1840Den 1536 768 404 345 25 r1840Part2 r1840Part3
private theorem r1840S0N2708 : Budget r1840Packed 1840 r1840Den 0 2708 466 := @join r1840Packed 1840 r1840Den 0 1536 1172 96 370 r1840S0N1536 r1840S1536N1172
theorem r1840 : (∑ j : Row, |coeff 1840 j|) ≤ 8/10^11 :=
  close_row 1840 (p:=r1840Packed) (d:=r1840Den) (b:=466) r1840Bits r1840Scale (by decide) r1840S0N2708
#print axioms r1840
end HopfSpec.MixedReport.FrozenRows.RowBatch
