import Round2uBatch1636P0
import Round2uBatch1636P1
import Round2uBatch1636P2
import Round2uBatch1636P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1636S0N1536 : Budget r1636Packed 1636 r1636Den 0 1536 96 := @join r1636Packed 1636 r1636Den 0 768 768 48 48 r1636Part0 r1636Part1
private theorem r1636S1536N1172 : Budget r1636Packed 1636 r1636Den 1536 1172 562 := @join r1636Packed 1636 r1636Den 1536 768 404 537 25 r1636Part2 r1636Part3
private theorem r1636S0N2708 : Budget r1636Packed 1636 r1636Den 0 2708 658 := @join r1636Packed 1636 r1636Den 0 1536 1172 96 562 r1636S0N1536 r1636S1536N1172
theorem r1636 : (∑ j : Row, |coeff 1636 j|) ≤ 8/10^11 :=
  close_row 1636 (p:=r1636Packed) (d:=r1636Den) (b:=658) r1636Bits r1636Scale (by decide) r1636S0N2708
#print axioms r1636
end HopfSpec.MixedReport.FrozenRows.RowBatch
