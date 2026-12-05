import Round2uBatch1407P0
import Round2uBatch1407P1
import Round2uBatch1407P2
import Round2uBatch1407P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1407S0N1536 : Budget r1407Packed 1407 r1407Den 0 1536 275 := @join r1407Packed 1407 r1407Den 0 768 768 48 227 r1407Part0 r1407Part1
private theorem r1407S1536N1172 : Budget r1407Packed 1407 r1407Den 1536 1172 806 := @join r1407Packed 1407 r1407Den 1536 768 404 781 25 r1407Part2 r1407Part3
private theorem r1407S0N2708 : Budget r1407Packed 1407 r1407Den 0 2708 1081 := @join r1407Packed 1407 r1407Den 0 1536 1172 275 806 r1407S0N1536 r1407S1536N1172
theorem r1407 : (∑ j : Row, |coeff 1407 j|) ≤ 8/10^11 :=
  close_row 1407 (p:=r1407Packed) (d:=r1407Den) (b:=1081) r1407Bits r1407Scale (by decide) r1407S0N2708
#print axioms r1407
end HopfSpec.MixedReport.FrozenRows.RowBatch
