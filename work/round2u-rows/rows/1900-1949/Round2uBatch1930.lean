import Round2uBatch1930P0
import Round2uBatch1930P1
import Round2uBatch1930P2
import Round2uBatch1930P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1930S0N1536 : Budget r1930Packed 1930 r1930Den 0 1536 96 := @join r1930Packed 1930 r1930Den 0 768 768 48 48 r1930Part0 r1930Part1
private theorem r1930S1536N1172 : Budget r1930Packed 1930 r1930Den 1536 1172 1053 := @join r1930Packed 1930 r1930Den 1536 768 404 1028 25 r1930Part2 r1930Part3
private theorem r1930S0N2708 : Budget r1930Packed 1930 r1930Den 0 2708 1149 := @join r1930Packed 1930 r1930Den 0 1536 1172 96 1053 r1930S0N1536 r1930S1536N1172
theorem r1930 : (∑ j : Row, |coeff 1930 j|) ≤ 8/10^11 :=
  close_row 1930 (p:=r1930Packed) (d:=r1930Den) (b:=1149) r1930Bits r1930Scale (by decide) r1930S0N2708
#print axioms r1930
end HopfSpec.MixedReport.FrozenRows.RowBatch
