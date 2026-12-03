import Round2uBatch0085P0
import Round2uBatch0085P1
import Round2uBatch0085P2
import Round2uBatch0085P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0085S0N1536 : Budget r0085Packed 85 r0085Den 0 1536 2444 := @join r0085Packed 85 r0085Den 0 768 768 1132 1312 r0085Part0 r0085Part1
private theorem r0085S1536N1172 : Budget r0085Packed 85 r0085Den 1536 1172 1430 := @join r0085Packed 85 r0085Den 1536 768 404 1405 25 r0085Part2 r0085Part3
private theorem r0085S0N2708 : Budget r0085Packed 85 r0085Den 0 2708 3874 := @join r0085Packed 85 r0085Den 0 1536 1172 2444 1430 r0085S0N1536 r0085S1536N1172
theorem r0085 : (∑ j : Row, |coeff 85 j|) ≤ 8/10^11 :=
  close_row 85 (p:=r0085Packed) (d:=r0085Den) (b:=3874) r0085Bits r0085Scale (by decide) r0085S0N2708
#print axioms r0085
end HopfSpec.MixedReport.FrozenRows.RowBatch
