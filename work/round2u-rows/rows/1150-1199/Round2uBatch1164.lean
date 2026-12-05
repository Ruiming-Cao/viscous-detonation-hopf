import Round2uBatch1164P0
import Round2uBatch1164P1
import Round2uBatch1164P2
import Round2uBatch1164P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1164S0N1536 : Budget r1164Packed 1164 r1164Den 0 1536 394 := @join r1164Packed 1164 r1164Den 0 768 768 48 346 r1164Part0 r1164Part1
private theorem r1164S1536N1172 : Budget r1164Packed 1164 r1164Den 1536 1172 639 := @join r1164Packed 1164 r1164Den 1536 768 404 614 25 r1164Part2 r1164Part3
private theorem r1164S0N2708 : Budget r1164Packed 1164 r1164Den 0 2708 1033 := @join r1164Packed 1164 r1164Den 0 1536 1172 394 639 r1164S0N1536 r1164S1536N1172
theorem r1164 : (∑ j : Row, |coeff 1164 j|) ≤ 8/10^11 :=
  close_row 1164 (p:=r1164Packed) (d:=r1164Den) (b:=1033) r1164Bits r1164Scale (by decide) r1164S0N2708
#print axioms r1164
end HopfSpec.MixedReport.FrozenRows.RowBatch
