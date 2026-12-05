import Round2uBatch1650P0
import Round2uBatch1650P1
import Round2uBatch1650P2
import Round2uBatch1650P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1650S0N1536 : Budget r1650Packed 1650 r1650Den 0 1536 96 := @join r1650Packed 1650 r1650Den 0 768 768 48 48 r1650Part0 r1650Part1
private theorem r1650S1536N1172 : Budget r1650Packed 1650 r1650Den 1536 1172 2037 := @join r1650Packed 1650 r1650Den 1536 768 404 2012 25 r1650Part2 r1650Part3
private theorem r1650S0N2708 : Budget r1650Packed 1650 r1650Den 0 2708 2133 := @join r1650Packed 1650 r1650Den 0 1536 1172 96 2037 r1650S0N1536 r1650S1536N1172
theorem r1650 : (∑ j : Row, |coeff 1650 j|) ≤ 8/10^11 :=
  close_row 1650 (p:=r1650Packed) (d:=r1650Den) (b:=2133) r1650Bits r1650Scale (by decide) r1650S0N2708
#print axioms r1650
end HopfSpec.MixedReport.FrozenRows.RowBatch
