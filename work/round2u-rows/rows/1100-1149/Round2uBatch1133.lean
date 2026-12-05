import Round2uBatch1133P0
import Round2uBatch1133P1
import Round2uBatch1133P2
import Round2uBatch1133P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1133S0N1536 : Budget r1133Packed 1133 r1133Den 0 1536 838 := @join r1133Packed 1133 r1133Den 0 768 768 48 790 r1133Part0 r1133Part1
private theorem r1133S1536N1172 : Budget r1133Packed 1133 r1133Den 1536 1172 1408 := @join r1133Packed 1133 r1133Den 1536 768 404 1383 25 r1133Part2 r1133Part3
private theorem r1133S0N2708 : Budget r1133Packed 1133 r1133Den 0 2708 2246 := @join r1133Packed 1133 r1133Den 0 1536 1172 838 1408 r1133S0N1536 r1133S1536N1172
theorem r1133 : (∑ j : Row, |coeff 1133 j|) ≤ 8/10^11 :=
  close_row 1133 (p:=r1133Packed) (d:=r1133Den) (b:=2246) r1133Bits r1133Scale (by decide) r1133S0N2708
#print axioms r1133
end HopfSpec.MixedReport.FrozenRows.RowBatch
