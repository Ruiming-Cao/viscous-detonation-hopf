import Round2uBatch1537P0
import Round2uBatch1537P1
import Round2uBatch1537P2
import Round2uBatch1537P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1537S0N1536 : Budget r1537Packed 1537 r1537Den 0 1536 101 := @join r1537Packed 1537 r1537Den 0 768 768 48 53 r1537Part0 r1537Part1
private theorem r1537S1536N1172 : Budget r1537Packed 1537 r1537Den 1536 1172 1311 := @join r1537Packed 1537 r1537Den 1536 768 404 1286 25 r1537Part2 r1537Part3
private theorem r1537S0N2708 : Budget r1537Packed 1537 r1537Den 0 2708 1412 := @join r1537Packed 1537 r1537Den 0 1536 1172 101 1311 r1537S0N1536 r1537S1536N1172
theorem r1537 : (∑ j : Row, |coeff 1537 j|) ≤ 8/10^11 :=
  close_row 1537 (p:=r1537Packed) (d:=r1537Den) (b:=1412) r1537Bits r1537Scale (by decide) r1537S0N2708
#print axioms r1537
end HopfSpec.MixedReport.FrozenRows.RowBatch
