import Round2uBatch0930P0
import Round2uBatch0930P1
import Round2uBatch0930P2
import Round2uBatch0930P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0930S0N1536 : Budget r0930Packed 930 r0930Den 0 1536 1936 := @join r0930Packed 930 r0930Den 0 768 768 48 1888 r0930Part0 r0930Part1
private theorem r0930S1536N1172 : Budget r0930Packed 930 r0930Den 1536 1172 2244 := @join r0930Packed 930 r0930Den 1536 768 404 2218 26 r0930Part2 r0930Part3
private theorem r0930S0N2708 : Budget r0930Packed 930 r0930Den 0 2708 4180 := @join r0930Packed 930 r0930Den 0 1536 1172 1936 2244 r0930S0N1536 r0930S1536N1172
theorem r0930 : (∑ j : Row, |coeff 930 j|) ≤ 8/10^11 :=
  close_row 930 (p:=r0930Packed) (d:=r0930Den) (b:=4180) r0930Bits r0930Scale (by decide) r0930S0N2708
#print axioms r0930
end HopfSpec.MixedReport.FrozenRows.RowBatch
