import Round2uBatch1530P0
import Round2uBatch1530P1
import Round2uBatch1530P2
import Round2uBatch1530P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1530S0N1536 : Budget r1530Packed 1530 r1530Den 0 1536 176 := @join r1530Packed 1530 r1530Den 0 768 768 48 128 r1530Part0 r1530Part1
private theorem r1530S1536N1172 : Budget r1530Packed 1530 r1530Den 1536 1172 2321 := @join r1530Packed 1530 r1530Den 1536 768 404 2295 26 r1530Part2 r1530Part3
private theorem r1530S0N2708 : Budget r1530Packed 1530 r1530Den 0 2708 2497 := @join r1530Packed 1530 r1530Den 0 1536 1172 176 2321 r1530S0N1536 r1530S1536N1172
theorem r1530 : (∑ j : Row, |coeff 1530 j|) ≤ 8/10^11 :=
  close_row 1530 (p:=r1530Packed) (d:=r1530Den) (b:=2497) r1530Bits r1530Scale (by decide) r1530S0N2708
#print axioms r1530
end HopfSpec.MixedReport.FrozenRows.RowBatch
