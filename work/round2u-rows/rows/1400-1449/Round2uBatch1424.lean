import Round2uBatch1424P0
import Round2uBatch1424P1
import Round2uBatch1424P2
import Round2uBatch1424P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1424S0N1536 : Budget r1424Packed 1424 r1424Den 0 1536 182 := @join r1424Packed 1424 r1424Den 0 768 768 48 134 r1424Part0 r1424Part1
private theorem r1424S1536N1172 : Budget r1424Packed 1424 r1424Den 1536 1172 594 := @join r1424Packed 1424 r1424Den 1536 768 404 569 25 r1424Part2 r1424Part3
private theorem r1424S0N2708 : Budget r1424Packed 1424 r1424Den 0 2708 776 := @join r1424Packed 1424 r1424Den 0 1536 1172 182 594 r1424S0N1536 r1424S1536N1172
theorem r1424 : (∑ j : Row, |coeff 1424 j|) ≤ 8/10^11 :=
  close_row 1424 (p:=r1424Packed) (d:=r1424Den) (b:=776) r1424Bits r1424Scale (by decide) r1424S0N2708
#print axioms r1424
end HopfSpec.MixedReport.FrozenRows.RowBatch
