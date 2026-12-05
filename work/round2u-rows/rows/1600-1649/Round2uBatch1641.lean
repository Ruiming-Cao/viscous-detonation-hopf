import Round2uBatch1641P0
import Round2uBatch1641P1
import Round2uBatch1641P2
import Round2uBatch1641P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1641S0N1536 : Budget r1641Packed 1641 r1641Den 0 1536 96 := @join r1641Packed 1641 r1641Den 0 768 768 48 48 r1641Part0 r1641Part1
private theorem r1641S1536N1172 : Budget r1641Packed 1641 r1641Den 1536 1172 1110 := @join r1641Packed 1641 r1641Den 1536 768 404 1085 25 r1641Part2 r1641Part3
private theorem r1641S0N2708 : Budget r1641Packed 1641 r1641Den 0 2708 1206 := @join r1641Packed 1641 r1641Den 0 1536 1172 96 1110 r1641S0N1536 r1641S1536N1172
theorem r1641 : (∑ j : Row, |coeff 1641 j|) ≤ 8/10^11 :=
  close_row 1641 (p:=r1641Packed) (d:=r1641Den) (b:=1206) r1641Bits r1641Scale (by decide) r1641S0N2708
#print axioms r1641
end HopfSpec.MixedReport.FrozenRows.RowBatch
