import Round2uBatch0396P0
import Round2uBatch0396P1
import Round2uBatch0396P2
import Round2uBatch0396P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0396S0N1536 : Budget r0396Packed 396 r0396Den 0 1536 899 := @join r0396Packed 396 r0396Den 0 768 768 296 603 r0396Part0 r0396Part1
private theorem r0396S1536N1172 : Budget r0396Packed 396 r0396Den 1536 1172 618 := @join r0396Packed 396 r0396Den 1536 768 404 593 25 r0396Part2 r0396Part3
private theorem r0396S0N2708 : Budget r0396Packed 396 r0396Den 0 2708 1517 := @join r0396Packed 396 r0396Den 0 1536 1172 899 618 r0396S0N1536 r0396S1536N1172
theorem r0396 : (∑ j : Row, |coeff 396 j|) ≤ 8/10^11 :=
  close_row 396 (p:=r0396Packed) (d:=r0396Den) (b:=1517) r0396Bits r0396Scale (by decide) r0396S0N2708
#print axioms r0396
end HopfSpec.MixedReport.FrozenRows.RowBatch
