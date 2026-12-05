import Round2uBatch1614P0
import Round2uBatch1614P1
import Round2uBatch1614P2
import Round2uBatch1614P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1614S0N1536 : Budget r1614Packed 1614 r1614Den 0 1536 96 := @join r1614Packed 1614 r1614Den 0 768 768 48 48 r1614Part0 r1614Part1
private theorem r1614S1536N1172 : Budget r1614Packed 1614 r1614Den 1536 1172 1987 := @join r1614Packed 1614 r1614Den 1536 768 404 1961 26 r1614Part2 r1614Part3
private theorem r1614S0N2708 : Budget r1614Packed 1614 r1614Den 0 2708 2083 := @join r1614Packed 1614 r1614Den 0 1536 1172 96 1987 r1614S0N1536 r1614S1536N1172
theorem r1614 : (∑ j : Row, |coeff 1614 j|) ≤ 8/10^11 :=
  close_row 1614 (p:=r1614Packed) (d:=r1614Den) (b:=2083) r1614Bits r1614Scale (by decide) r1614S0N2708
#print axioms r1614
end HopfSpec.MixedReport.FrozenRows.RowBatch
