import Round2uBatch0711P0
import Round2uBatch0711P1
import Round2uBatch0711P2
import Round2uBatch0711P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0711S0N1536 : Budget r0711Packed 711 r0711Den 0 1536 935 := @join r0711Packed 711 r0711Den 0 768 768 138 797 r0711Part0 r0711Part1
private theorem r0711S1536N1172 : Budget r0711Packed 711 r0711Den 1536 1172 791 := @join r0711Packed 711 r0711Den 1536 768 404 766 25 r0711Part2 r0711Part3
private theorem r0711S0N2708 : Budget r0711Packed 711 r0711Den 0 2708 1726 := @join r0711Packed 711 r0711Den 0 1536 1172 935 791 r0711S0N1536 r0711S1536N1172
theorem r0711 : (∑ j : Row, |coeff 711 j|) ≤ 8/10^11 :=
  close_row 711 (p:=r0711Packed) (d:=r0711Den) (b:=1726) r0711Bits r0711Scale (by decide) r0711S0N2708
#print axioms r0711
end HopfSpec.MixedReport.FrozenRows.RowBatch
