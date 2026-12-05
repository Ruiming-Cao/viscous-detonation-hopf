import Round2uBatch1660P0
import Round2uBatch1660P1
import Round2uBatch1660P2
import Round2uBatch1660P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1660S0N1536 : Budget r1660Packed 1660 r1660Den 0 1536 96 := @join r1660Packed 1660 r1660Den 0 768 768 48 48 r1660Part0 r1660Part1
private theorem r1660S1536N1172 : Budget r1660Packed 1660 r1660Den 1536 1172 528 := @join r1660Packed 1660 r1660Den 1536 768 404 503 25 r1660Part2 r1660Part3
private theorem r1660S0N2708 : Budget r1660Packed 1660 r1660Den 0 2708 624 := @join r1660Packed 1660 r1660Den 0 1536 1172 96 528 r1660S0N1536 r1660S1536N1172
theorem r1660 : (∑ j : Row, |coeff 1660 j|) ≤ 8/10^11 :=
  close_row 1660 (p:=r1660Packed) (d:=r1660Den) (b:=624) r1660Bits r1660Scale (by decide) r1660S0N2708
#print axioms r1660
end HopfSpec.MixedReport.FrozenRows.RowBatch
