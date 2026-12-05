import Round2uBatch1848P0
import Round2uBatch1848P1
import Round2uBatch1848P2
import Round2uBatch1848P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1848S0N1536 : Budget r1848Packed 1848 r1848Den 0 1536 96 := @join r1848Packed 1848 r1848Den 0 768 768 48 48 r1848Part0 r1848Part1
private theorem r1848S1536N1172 : Budget r1848Packed 1848 r1848Den 1536 1172 352 := @join r1848Packed 1848 r1848Den 1536 768 404 327 25 r1848Part2 r1848Part3
private theorem r1848S0N2708 : Budget r1848Packed 1848 r1848Den 0 2708 448 := @join r1848Packed 1848 r1848Den 0 1536 1172 96 352 r1848S0N1536 r1848S1536N1172
theorem r1848 : (∑ j : Row, |coeff 1848 j|) ≤ 8/10^11 :=
  close_row 1848 (p:=r1848Packed) (d:=r1848Den) (b:=448) r1848Bits r1848Scale (by decide) r1848S0N2708
#print axioms r1848
end HopfSpec.MixedReport.FrozenRows.RowBatch
