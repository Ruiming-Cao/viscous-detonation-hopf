import Round2uBatch1484P0
import Round2uBatch1484P1
import Round2uBatch1484P2
import Round2uBatch1484P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1484S0N1536 : Budget r1484Packed 1484 r1484Den 0 1536 139 := @join r1484Packed 1484 r1484Den 0 768 768 48 91 r1484Part0 r1484Part1
private theorem r1484S1536N1172 : Budget r1484Packed 1484 r1484Den 1536 1172 617 := @join r1484Packed 1484 r1484Den 1536 768 404 592 25 r1484Part2 r1484Part3
private theorem r1484S0N2708 : Budget r1484Packed 1484 r1484Den 0 2708 756 := @join r1484Packed 1484 r1484Den 0 1536 1172 139 617 r1484S0N1536 r1484S1536N1172
theorem r1484 : (∑ j : Row, |coeff 1484 j|) ≤ 8/10^11 :=
  close_row 1484 (p:=r1484Packed) (d:=r1484Den) (b:=756) r1484Bits r1484Scale (by decide) r1484S0N2708
#print axioms r1484
end HopfSpec.MixedReport.FrozenRows.RowBatch
