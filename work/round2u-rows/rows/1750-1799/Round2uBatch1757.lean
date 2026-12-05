import Round2uBatch1757P0
import Round2uBatch1757P1
import Round2uBatch1757P2
import Round2uBatch1757P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1757S0N1536 : Budget r1757Packed 1757 r1757Den 0 1536 96 := @join r1757Packed 1757 r1757Den 0 768 768 48 48 r1757Part0 r1757Part1
private theorem r1757S1536N1172 : Budget r1757Packed 1757 r1757Den 1536 1172 945 := @join r1757Packed 1757 r1757Den 1536 768 404 920 25 r1757Part2 r1757Part3
private theorem r1757S0N2708 : Budget r1757Packed 1757 r1757Den 0 2708 1041 := @join r1757Packed 1757 r1757Den 0 1536 1172 96 945 r1757S0N1536 r1757S1536N1172
theorem r1757 : (∑ j : Row, |coeff 1757 j|) ≤ 8/10^11 :=
  close_row 1757 (p:=r1757Packed) (d:=r1757Den) (b:=1041) r1757Bits r1757Scale (by decide) r1757S0N2708
#print axioms r1757
end HopfSpec.MixedReport.FrozenRows.RowBatch
