import Round2uBatch1994P0
import Round2uBatch1994P1
import Round2uBatch1994P2
import Round2uBatch1994P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1994S0N1536 : Budget r1994Packed 1994 r1994Den 0 1536 96 := @join r1994Packed 1994 r1994Den 0 768 768 48 48 r1994Part0 r1994Part1
private theorem r1994S1536N1172 : Budget r1994Packed 1994 r1994Den 1536 1172 787 := @join r1994Packed 1994 r1994Den 1536 768 404 760 27 r1994Part2 r1994Part3
private theorem r1994S0N2708 : Budget r1994Packed 1994 r1994Den 0 2708 883 := @join r1994Packed 1994 r1994Den 0 1536 1172 96 787 r1994S0N1536 r1994S1536N1172
theorem r1994 : (∑ j : Row, |coeff 1994 j|) ≤ 8/10^11 :=
  close_row 1994 (p:=r1994Packed) (d:=r1994Den) (b:=883) r1994Bits r1994Scale (by decide) r1994S0N2708
#print axioms r1994
end HopfSpec.MixedReport.FrozenRows.RowBatch
