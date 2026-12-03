import Round2uBatch0180P0
import Round2uBatch0180P1
import Round2uBatch0180P2
import Round2uBatch0180P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0180S0N1536 : Budget r0180Packed 180 r0180Den 0 1536 984 := @join r0180Packed 180 r0180Den 0 768 768 425 559 r0180Part0 r0180Part1
private theorem r0180S1536N1172 : Budget r0180Packed 180 r0180Den 1536 1172 638 := @join r0180Packed 180 r0180Den 1536 768 404 613 25 r0180Part2 r0180Part3
private theorem r0180S0N2708 : Budget r0180Packed 180 r0180Den 0 2708 1622 := @join r0180Packed 180 r0180Den 0 1536 1172 984 638 r0180S0N1536 r0180S1536N1172
theorem r0180 : (∑ j : Row, |coeff 180 j|) ≤ 8/10^11 :=
  close_row 180 (p:=r0180Packed) (d:=r0180Den) (b:=1622) r0180Bits r0180Scale (by decide) r0180S0N2708
#print axioms r0180
end HopfSpec.MixedReport.FrozenRows.RowBatch
