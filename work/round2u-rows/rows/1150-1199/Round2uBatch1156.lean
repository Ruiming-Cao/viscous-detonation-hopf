import Round2uBatch1156P0
import Round2uBatch1156P1
import Round2uBatch1156P2
import Round2uBatch1156P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1156S0N1536 : Budget r1156Packed 1156 r1156Den 0 1536 363 := @join r1156Packed 1156 r1156Den 0 768 768 48 315 r1156Part0 r1156Part1
private theorem r1156S1536N1172 : Budget r1156Packed 1156 r1156Den 1536 1172 642 := @join r1156Packed 1156 r1156Den 1536 768 404 617 25 r1156Part2 r1156Part3
private theorem r1156S0N2708 : Budget r1156Packed 1156 r1156Den 0 2708 1005 := @join r1156Packed 1156 r1156Den 0 1536 1172 363 642 r1156S0N1536 r1156S1536N1172
theorem r1156 : (∑ j : Row, |coeff 1156 j|) ≤ 8/10^11 :=
  close_row 1156 (p:=r1156Packed) (d:=r1156Den) (b:=1005) r1156Bits r1156Scale (by decide) r1156S0N2708
#print axioms r1156
end HopfSpec.MixedReport.FrozenRows.RowBatch
