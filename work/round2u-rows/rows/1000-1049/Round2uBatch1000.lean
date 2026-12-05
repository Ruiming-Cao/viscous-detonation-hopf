import Round2uBatch1000P0
import Round2uBatch1000P1
import Round2uBatch1000P2
import Round2uBatch1000P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1000S0N1536 : Budget r1000Packed 1000 r1000Den 0 1536 483 := @join r1000Packed 1000 r1000Den 0 768 768 48 435 r1000Part0 r1000Part1
private theorem r1000S1536N1172 : Budget r1000Packed 1000 r1000Den 1536 1172 626 := @join r1000Packed 1000 r1000Den 1536 768 404 601 25 r1000Part2 r1000Part3
private theorem r1000S0N2708 : Budget r1000Packed 1000 r1000Den 0 2708 1109 := @join r1000Packed 1000 r1000Den 0 1536 1172 483 626 r1000S0N1536 r1000S1536N1172
theorem r1000 : (∑ j : Row, |coeff 1000 j|) ≤ 8/10^11 :=
  close_row 1000 (p:=r1000Packed) (d:=r1000Den) (b:=1109) r1000Bits r1000Scale (by decide) r1000S0N2708
#print axioms r1000
end HopfSpec.MixedReport.FrozenRows.RowBatch
