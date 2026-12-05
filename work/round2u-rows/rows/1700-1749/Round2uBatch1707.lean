import Round2uBatch1707P0
import Round2uBatch1707P1
import Round2uBatch1707P2
import Round2uBatch1707P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1707S0N1536 : Budget r1707Packed 1707 r1707Den 0 1536 96 := @join r1707Packed 1707 r1707Den 0 768 768 48 48 r1707Part0 r1707Part1
private theorem r1707S1536N1172 : Budget r1707Packed 1707 r1707Den 1536 1172 574 := @join r1707Packed 1707 r1707Den 1536 768 404 549 25 r1707Part2 r1707Part3
private theorem r1707S0N2708 : Budget r1707Packed 1707 r1707Den 0 2708 670 := @join r1707Packed 1707 r1707Den 0 1536 1172 96 574 r1707S0N1536 r1707S1536N1172
theorem r1707 : (∑ j : Row, |coeff 1707 j|) ≤ 8/10^11 :=
  close_row 1707 (p:=r1707Packed) (d:=r1707Den) (b:=670) r1707Bits r1707Scale (by decide) r1707S0N2708
#print axioms r1707
end HopfSpec.MixedReport.FrozenRows.RowBatch
