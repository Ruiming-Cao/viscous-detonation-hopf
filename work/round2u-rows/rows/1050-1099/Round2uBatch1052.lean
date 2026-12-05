import Round2uBatch1052P0
import Round2uBatch1052P1
import Round2uBatch1052P2
import Round2uBatch1052P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1052S0N1536 : Budget r1052Packed 1052 r1052Den 0 1536 471 := @join r1052Packed 1052 r1052Den 0 768 768 48 423 r1052Part0 r1052Part1
private theorem r1052S1536N1172 : Budget r1052Packed 1052 r1052Den 1536 1172 625 := @join r1052Packed 1052 r1052Den 1536 768 404 600 25 r1052Part2 r1052Part3
private theorem r1052S0N2708 : Budget r1052Packed 1052 r1052Den 0 2708 1096 := @join r1052Packed 1052 r1052Den 0 1536 1172 471 625 r1052S0N1536 r1052S1536N1172
theorem r1052 : (∑ j : Row, |coeff 1052 j|) ≤ 8/10^11 :=
  close_row 1052 (p:=r1052Packed) (d:=r1052Den) (b:=1096) r1052Bits r1052Scale (by decide) r1052S0N2708
#print axioms r1052
end HopfSpec.MixedReport.FrozenRows.RowBatch
