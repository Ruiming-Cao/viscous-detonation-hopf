import Round2uBatch0350P0
import Round2uBatch0350P1
import Round2uBatch0350P2
import Round2uBatch0350P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0350S0N1536 : Budget r0350Packed 350 r0350Den 0 1536 3654 := @join r0350Packed 350 r0350Den 0 768 768 1283 2371 r0350Part0 r0350Part1
private theorem r0350S1536N1172 : Budget r0350Packed 350 r0350Den 1536 1172 2492 := @join r0350Packed 350 r0350Den 1536 768 404 2466 26 r0350Part2 r0350Part3
private theorem r0350S0N2708 : Budget r0350Packed 350 r0350Den 0 2708 6146 := @join r0350Packed 350 r0350Den 0 1536 1172 3654 2492 r0350S0N1536 r0350S1536N1172
theorem r0350 : (∑ j : Row, |coeff 350 j|) ≤ 8/10^11 :=
  close_row 350 (p:=r0350Packed) (d:=r0350Den) (b:=6146) r0350Bits r0350Scale (by decide) r0350S0N2708
#print axioms r0350
end HopfSpec.MixedReport.FrozenRows.RowBatch
