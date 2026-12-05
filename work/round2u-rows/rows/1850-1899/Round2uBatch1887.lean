import Round2uBatch1887P0
import Round2uBatch1887P1
import Round2uBatch1887P2
import Round2uBatch1887P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1887S0N1536 : Budget r1887Packed 1887 r1887Den 0 1536 96 := @join r1887Packed 1887 r1887Den 0 768 768 48 48 r1887Part0 r1887Part1
private theorem r1887S1536N1172 : Budget r1887Packed 1887 r1887Den 1536 1172 488 := @join r1887Packed 1887 r1887Den 1536 768 404 463 25 r1887Part2 r1887Part3
private theorem r1887S0N2708 : Budget r1887Packed 1887 r1887Den 0 2708 584 := @join r1887Packed 1887 r1887Den 0 1536 1172 96 488 r1887S0N1536 r1887S1536N1172
theorem r1887 : (∑ j : Row, |coeff 1887 j|) ≤ 8/10^11 :=
  close_row 1887 (p:=r1887Packed) (d:=r1887Den) (b:=584) r1887Bits r1887Scale (by decide) r1887S0N2708
#print axioms r1887
end HopfSpec.MixedReport.FrozenRows.RowBatch
