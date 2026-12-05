import Round2uBatch1854P0
import Round2uBatch1854P1
import Round2uBatch1854P2
import Round2uBatch1854P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1854S0N1536 : Budget r1854Packed 1854 r1854Den 0 1536 96 := @join r1854Packed 1854 r1854Den 0 768 768 48 48 r1854Part0 r1854Part1
private theorem r1854S1536N1172 : Budget r1854Packed 1854 r1854Den 1536 1172 1390 := @join r1854Packed 1854 r1854Den 1536 768 404 1365 25 r1854Part2 r1854Part3
private theorem r1854S0N2708 : Budget r1854Packed 1854 r1854Den 0 2708 1486 := @join r1854Packed 1854 r1854Den 0 1536 1172 96 1390 r1854S0N1536 r1854S1536N1172
theorem r1854 : (∑ j : Row, |coeff 1854 j|) ≤ 8/10^11 :=
  close_row 1854 (p:=r1854Packed) (d:=r1854Den) (b:=1486) r1854Bits r1854Scale (by decide) r1854S0N2708
#print axioms r1854
end HopfSpec.MixedReport.FrozenRows.RowBatch
