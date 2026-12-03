import Round2uBatch0048P0
import Round2uBatch0048P1
import Round2uBatch0048P2
import Round2uBatch0048P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0048S0N1536 : Budget r0048Packed 48 r0048Den 0 1536 1088 := @join r0048Packed 48 r0048Den 0 768 768 512 576 r0048Part0 r0048Part1
private theorem r0048S1536N1172 : Budget r0048Packed 48 r0048Den 1536 1172 599 := @join r0048Packed 48 r0048Den 1536 768 404 574 25 r0048Part2 r0048Part3
private theorem r0048S0N2708 : Budget r0048Packed 48 r0048Den 0 2708 1687 := @join r0048Packed 48 r0048Den 0 1536 1172 1088 599 r0048S0N1536 r0048S1536N1172
theorem r0048 : (∑ j : Row, |coeff 48 j|) ≤ 8/10^11 :=
  close_row 48 (p:=r0048Packed) (d:=r0048Den) (b:=1687) r0048Bits r0048Scale (by decide) r0048S0N2708
#print axioms r0048
end HopfSpec.MixedReport.FrozenRows.RowBatch
