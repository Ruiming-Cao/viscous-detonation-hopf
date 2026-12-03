import Round2uBatch0100P0
import Round2uBatch0100P1
import Round2uBatch0100P2
import Round2uBatch0100P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0100S0N1536 : Budget r0100Packed 100 r0100Den 0 1536 1072 := @join r0100Packed 100 r0100Den 0 768 768 479 593 r0100Part0 r0100Part1
private theorem r0100S1536N1172 : Budget r0100Packed 100 r0100Den 1536 1172 603 := @join r0100Packed 100 r0100Den 1536 768 404 578 25 r0100Part2 r0100Part3
private theorem r0100S0N2708 : Budget r0100Packed 100 r0100Den 0 2708 1675 := @join r0100Packed 100 r0100Den 0 1536 1172 1072 603 r0100S0N1536 r0100S1536N1172
theorem r0100 : (∑ j : Row, |coeff 100 j|) ≤ 8/10^11 :=
  close_row 100 (p:=r0100Packed) (d:=r0100Den) (b:=1675) r0100Bits r0100Scale (by decide) r0100S0N2708
#print axioms r0100
end HopfSpec.MixedReport.FrozenRows.RowBatch
