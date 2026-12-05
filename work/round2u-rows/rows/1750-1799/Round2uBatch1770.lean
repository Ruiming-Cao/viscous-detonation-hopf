import Round2uBatch1770P0
import Round2uBatch1770P1
import Round2uBatch1770P2
import Round2uBatch1770P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1770S0N1536 : Budget r1770Packed 1770 r1770Den 0 1536 96 := @join r1770Packed 1770 r1770Den 0 768 768 48 48 r1770Part0 r1770Part1
private theorem r1770S1536N1172 : Budget r1770Packed 1770 r1770Den 1536 1172 1528 := @join r1770Packed 1770 r1770Den 1536 768 404 1502 26 r1770Part2 r1770Part3
private theorem r1770S0N2708 : Budget r1770Packed 1770 r1770Den 0 2708 1624 := @join r1770Packed 1770 r1770Den 0 1536 1172 96 1528 r1770S0N1536 r1770S1536N1172
theorem r1770 : (∑ j : Row, |coeff 1770 j|) ≤ 8/10^11 :=
  close_row 1770 (p:=r1770Packed) (d:=r1770Den) (b:=1624) r1770Bits r1770Scale (by decide) r1770S0N2708
#print axioms r1770
end HopfSpec.MixedReport.FrozenRows.RowBatch
