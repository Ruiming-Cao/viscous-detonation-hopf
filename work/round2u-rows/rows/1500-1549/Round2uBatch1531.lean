import Round2uBatch1531P0
import Round2uBatch1531P1
import Round2uBatch1531P2
import Round2uBatch1531P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1531S0N1536 : Budget r1531Packed 1531 r1531Den 0 1536 123 := @join r1531Packed 1531 r1531Den 0 768 768 48 75 r1531Part0 r1531Part1
private theorem r1531S1536N1172 : Budget r1531Packed 1531 r1531Den 1536 1172 815 := @join r1531Packed 1531 r1531Den 1536 768 404 790 25 r1531Part2 r1531Part3
private theorem r1531S0N2708 : Budget r1531Packed 1531 r1531Den 0 2708 938 := @join r1531Packed 1531 r1531Den 0 1536 1172 123 815 r1531S0N1536 r1531S1536N1172
theorem r1531 : (∑ j : Row, |coeff 1531 j|) ≤ 8/10^11 :=
  close_row 1531 (p:=r1531Packed) (d:=r1531Den) (b:=938) r1531Bits r1531Scale (by decide) r1531S0N2708
#print axioms r1531
end HopfSpec.MixedReport.FrozenRows.RowBatch
