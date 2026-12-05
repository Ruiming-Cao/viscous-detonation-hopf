import Round2uBatch1858P0
import Round2uBatch1858P1
import Round2uBatch1858P2
import Round2uBatch1858P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1858S0N1536 : Budget r1858Packed 1858 r1858Den 0 1536 96 := @join r1858Packed 1858 r1858Den 0 768 768 48 48 r1858Part0 r1858Part1
private theorem r1858S1536N1172 : Budget r1858Packed 1858 r1858Den 1536 1172 1232 := @join r1858Packed 1858 r1858Den 1536 768 404 1207 25 r1858Part2 r1858Part3
private theorem r1858S0N2708 : Budget r1858Packed 1858 r1858Den 0 2708 1328 := @join r1858Packed 1858 r1858Den 0 1536 1172 96 1232 r1858S0N1536 r1858S1536N1172
theorem r1858 : (∑ j : Row, |coeff 1858 j|) ≤ 8/10^11 :=
  close_row 1858 (p:=r1858Packed) (d:=r1858Den) (b:=1328) r1858Bits r1858Scale (by decide) r1858S0N2708
#print axioms r1858
end HopfSpec.MixedReport.FrozenRows.RowBatch
