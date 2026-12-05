import Round2uBatch1608P0
import Round2uBatch1608P1
import Round2uBatch1608P2
import Round2uBatch1608P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1608S0N1536 : Budget r1608Packed 1608 r1608Den 0 1536 96 := @join r1608Packed 1608 r1608Den 0 768 768 48 48 r1608Part0 r1608Part1
private theorem r1608S1536N1172 : Budget r1608Packed 1608 r1608Den 1536 1172 570 := @join r1608Packed 1608 r1608Den 1536 768 404 545 25 r1608Part2 r1608Part3
private theorem r1608S0N2708 : Budget r1608Packed 1608 r1608Den 0 2708 666 := @join r1608Packed 1608 r1608Den 0 1536 1172 96 570 r1608S0N1536 r1608S1536N1172
theorem r1608 : (∑ j : Row, |coeff 1608 j|) ≤ 8/10^11 :=
  close_row 1608 (p:=r1608Packed) (d:=r1608Den) (b:=666) r1608Bits r1608Scale (by decide) r1608S0N2708
#print axioms r1608
end HopfSpec.MixedReport.FrozenRows.RowBatch
