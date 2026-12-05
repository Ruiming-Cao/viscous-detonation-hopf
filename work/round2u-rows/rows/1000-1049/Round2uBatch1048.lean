import Round2uBatch1048P0
import Round2uBatch1048P1
import Round2uBatch1048P2
import Round2uBatch1048P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1048S0N1536 : Budget r1048Packed 1048 r1048Den 0 1536 444 := @join r1048Packed 1048 r1048Den 0 768 768 48 396 r1048Part0 r1048Part1
private theorem r1048S1536N1172 : Budget r1048Packed 1048 r1048Den 1536 1172 597 := @join r1048Packed 1048 r1048Den 1536 768 404 572 25 r1048Part2 r1048Part3
private theorem r1048S0N2708 : Budget r1048Packed 1048 r1048Den 0 2708 1041 := @join r1048Packed 1048 r1048Den 0 1536 1172 444 597 r1048S0N1536 r1048S1536N1172
theorem r1048 : (∑ j : Row, |coeff 1048 j|) ≤ 8/10^11 :=
  close_row 1048 (p:=r1048Packed) (d:=r1048Den) (b:=1041) r1048Bits r1048Scale (by decide) r1048S0N2708
#print axioms r1048
end HopfSpec.MixedReport.FrozenRows.RowBatch
