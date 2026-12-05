import Round2uBatch1481P0
import Round2uBatch1481P1
import Round2uBatch1481P2
import Round2uBatch1481P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1481S0N1536 : Budget r1481Packed 1481 r1481Den 0 1536 229 := @join r1481Packed 1481 r1481Den 0 768 768 48 181 r1481Part0 r1481Part1
private theorem r1481S1536N1172 : Budget r1481Packed 1481 r1481Den 1536 1172 1384 := @join r1481Packed 1481 r1481Den 1536 768 404 1359 25 r1481Part2 r1481Part3
private theorem r1481S0N2708 : Budget r1481Packed 1481 r1481Den 0 2708 1613 := @join r1481Packed 1481 r1481Den 0 1536 1172 229 1384 r1481S0N1536 r1481S1536N1172
theorem r1481 : (∑ j : Row, |coeff 1481 j|) ≤ 8/10^11 :=
  close_row 1481 (p:=r1481Packed) (d:=r1481Den) (b:=1613) r1481Bits r1481Scale (by decide) r1481S0N2708
#print axioms r1481
end HopfSpec.MixedReport.FrozenRows.RowBatch
