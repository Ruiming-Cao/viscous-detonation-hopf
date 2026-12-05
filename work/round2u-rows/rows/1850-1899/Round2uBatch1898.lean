import Round2uBatch1898P0
import Round2uBatch1898P1
import Round2uBatch1898P2
import Round2uBatch1898P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1898S0N1536 : Budget r1898Packed 1898 r1898Den 0 1536 96 := @join r1898Packed 1898 r1898Den 0 768 768 48 48 r1898Part0 r1898Part1
private theorem r1898S1536N1172 : Budget r1898Packed 1898 r1898Den 1536 1172 1075 := @join r1898Packed 1898 r1898Den 1536 768 404 1049 26 r1898Part2 r1898Part3
private theorem r1898S0N2708 : Budget r1898Packed 1898 r1898Den 0 2708 1171 := @join r1898Packed 1898 r1898Den 0 1536 1172 96 1075 r1898S0N1536 r1898S1536N1172
theorem r1898 : (∑ j : Row, |coeff 1898 j|) ≤ 8/10^11 :=
  close_row 1898 (p:=r1898Packed) (d:=r1898Den) (b:=1171) r1898Bits r1898Scale (by decide) r1898S0N2708
#print axioms r1898
end HopfSpec.MixedReport.FrozenRows.RowBatch
