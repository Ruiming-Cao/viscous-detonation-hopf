import Round2uBatch1896P0
import Round2uBatch1896P1
import Round2uBatch1896P2
import Round2uBatch1896P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1896S0N1536 : Budget r1896Packed 1896 r1896Den 0 1536 96 := @join r1896Packed 1896 r1896Den 0 768 768 48 48 r1896Part0 r1896Part1
private theorem r1896S1536N1172 : Budget r1896Packed 1896 r1896Den 1536 1172 274 := @join r1896Packed 1896 r1896Den 1536 768 404 249 25 r1896Part2 r1896Part3
private theorem r1896S0N2708 : Budget r1896Packed 1896 r1896Den 0 2708 370 := @join r1896Packed 1896 r1896Den 0 1536 1172 96 274 r1896S0N1536 r1896S1536N1172
theorem r1896 : (∑ j : Row, |coeff 1896 j|) ≤ 8/10^11 :=
  close_row 1896 (p:=r1896Packed) (d:=r1896Den) (b:=370) r1896Bits r1896Scale (by decide) r1896S0N2708
#print axioms r1896
end HopfSpec.MixedReport.FrozenRows.RowBatch
