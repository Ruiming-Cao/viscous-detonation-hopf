import Round2uBatch1100P0
import Round2uBatch1100P1
import Round2uBatch1100P2
import Round2uBatch1100P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1100S0N1536 : Budget r1100Packed 1100 r1100Den 0 1536 469 := @join r1100Packed 1100 r1100Den 0 768 768 48 421 r1100Part0 r1100Part1
private theorem r1100S1536N1172 : Budget r1100Packed 1100 r1100Den 1536 1172 611 := @join r1100Packed 1100 r1100Den 1536 768 404 586 25 r1100Part2 r1100Part3
private theorem r1100S0N2708 : Budget r1100Packed 1100 r1100Den 0 2708 1080 := @join r1100Packed 1100 r1100Den 0 1536 1172 469 611 r1100S0N1536 r1100S1536N1172
theorem r1100 : (∑ j : Row, |coeff 1100 j|) ≤ 8/10^11 :=
  close_row 1100 (p:=r1100Packed) (d:=r1100Den) (b:=1080) r1100Bits r1100Scale (by decide) r1100S0N2708
#print axioms r1100
end HopfSpec.MixedReport.FrozenRows.RowBatch
