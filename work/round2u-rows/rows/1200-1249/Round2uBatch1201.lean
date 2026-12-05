import Round2uBatch1201P0
import Round2uBatch1201P1
import Round2uBatch1201P2
import Round2uBatch1201P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1201S0N1536 : Budget r1201Packed 1201 r1201Den 0 1536 721 := @join r1201Packed 1201 r1201Den 0 768 768 48 673 r1201Part0 r1201Part1
private theorem r1201S1536N1172 : Budget r1201Packed 1201 r1201Den 1536 1172 1352 := @join r1201Packed 1201 r1201Den 1536 768 404 1327 25 r1201Part2 r1201Part3
private theorem r1201S0N2708 : Budget r1201Packed 1201 r1201Den 0 2708 2073 := @join r1201Packed 1201 r1201Den 0 1536 1172 721 1352 r1201S0N1536 r1201S1536N1172
theorem r1201 : (∑ j : Row, |coeff 1201 j|) ≤ 8/10^11 :=
  close_row 1201 (p:=r1201Packed) (d:=r1201Den) (b:=2073) r1201Bits r1201Scale (by decide) r1201S0N2708
#print axioms r1201
end HopfSpec.MixedReport.FrozenRows.RowBatch
