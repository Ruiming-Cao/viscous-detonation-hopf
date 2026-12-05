import Round2uBatch1017P0
import Round2uBatch1017P1
import Round2uBatch1017P2
import Round2uBatch1017P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1017S0N1536 : Budget r1017Packed 1017 r1017Den 0 1536 1020 := @join r1017Packed 1017 r1017Den 0 768 768 48 972 r1017Part0 r1017Part1
private theorem r1017S1536N1172 : Budget r1017Packed 1017 r1017Den 1536 1172 1350 := @join r1017Packed 1017 r1017Den 1536 768 404 1325 25 r1017Part2 r1017Part3
private theorem r1017S0N2708 : Budget r1017Packed 1017 r1017Den 0 2708 2370 := @join r1017Packed 1017 r1017Den 0 1536 1172 1020 1350 r1017S0N1536 r1017S1536N1172
theorem r1017 : (∑ j : Row, |coeff 1017 j|) ≤ 8/10^11 :=
  close_row 1017 (p:=r1017Packed) (d:=r1017Den) (b:=2370) r1017Bits r1017Scale (by decide) r1017S0N2708
#print axioms r1017
end HopfSpec.MixedReport.FrozenRows.RowBatch
