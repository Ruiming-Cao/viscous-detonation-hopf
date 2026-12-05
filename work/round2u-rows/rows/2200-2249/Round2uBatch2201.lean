import Round2uBatch2201P0
import Round2uBatch2201P1
import Round2uBatch2201P2
import Round2uBatch2201P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2201S0N1536 : Budget r2201Packed 2201 r2201Den 0 1536 96 := @join r2201Packed 2201 r2201Den 0 768 768 48 48 r2201Part0 r2201Part1
private theorem r2201S1536N1172 : Budget r2201Packed 2201 r2201Den 1536 1172 193 := @join r2201Packed 2201 r2201Den 1536 768 404 165 28 r2201Part2 r2201Part3
private theorem r2201S0N2708 : Budget r2201Packed 2201 r2201Den 0 2708 289 := @join r2201Packed 2201 r2201Den 0 1536 1172 96 193 r2201S0N1536 r2201S1536N1172
theorem r2201 : (∑ j : Row, |coeff 2201 j|) ≤ 8/10^11 :=
  close_row 2201 (p:=r2201Packed) (d:=r2201Den) (b:=289) r2201Bits r2201Scale (by decide) r2201S0N2708
#print axioms r2201
end HopfSpec.MixedReport.FrozenRows.RowBatch
