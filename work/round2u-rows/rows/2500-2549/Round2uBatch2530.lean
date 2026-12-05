import Round2uBatch2530P0
import Round2uBatch2530P1
import Round2uBatch2530P2
import Round2uBatch2530P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2530S0N1536 : Budget r2530Packed 2530 r2530Den 0 1536 96 := @join r2530Packed 2530 r2530Den 0 768 768 48 48 r2530Part0 r2530Part1
private theorem r2530S1536N1172 : Budget r2530Packed 2530 r2530Den 1536 1172 5180 := @join r2530Packed 2530 r2530Den 1536 768 404 48 5132 r2530Part2 r2530Part3
private theorem r2530S0N2708 : Budget r2530Packed 2530 r2530Den 0 2708 5276 := @join r2530Packed 2530 r2530Den 0 1536 1172 96 5180 r2530S0N1536 r2530S1536N1172
theorem r2530 : (∑ j : Row, |coeff 2530 j|) ≤ 8/10^11 :=
  close_row 2530 (p:=r2530Packed) (d:=r2530Den) (b:=5276) r2530Bits r2530Scale (by decide) r2530S0N2708
#print axioms r2530
end HopfSpec.MixedReport.FrozenRows.RowBatch
