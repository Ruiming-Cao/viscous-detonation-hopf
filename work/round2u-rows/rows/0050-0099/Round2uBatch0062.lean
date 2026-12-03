import Round2uBatch0062P0
import Round2uBatch0062P1
import Round2uBatch0062P2
import Round2uBatch0062P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0062S0N1536 : Budget r0062Packed 62 r0062Den 0 1536 4294 := @join r0062Packed 62 r0062Den 0 768 768 2160 2134 r0062Part0 r0062Part1
private theorem r0062S1536N1172 : Budget r0062Packed 62 r0062Den 1536 1172 2281 := @join r0062Packed 62 r0062Den 1536 768 404 2255 26 r0062Part2 r0062Part3
private theorem r0062S0N2708 : Budget r0062Packed 62 r0062Den 0 2708 6575 := @join r0062Packed 62 r0062Den 0 1536 1172 4294 2281 r0062S0N1536 r0062S1536N1172
theorem r0062 : (∑ j : Row, |coeff 62 j|) ≤ 8/10^11 :=
  close_row 62 (p:=r0062Packed) (d:=r0062Den) (b:=6575) r0062Bits r0062Scale (by decide) r0062S0N2708
#print axioms r0062
end HopfSpec.MixedReport.FrozenRows.RowBatch
