import Round2uBatch2062P0
import Round2uBatch2062P1
import Round2uBatch2062P2
import Round2uBatch2062P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2062S0N1536 : Budget r2062Packed 2062 r2062Den 0 1536 96 := @join r2062Packed 2062 r2062Den 0 768 768 48 48 r2062Part0 r2062Part1
private theorem r2062S1536N1172 : Budget r2062Packed 2062 r2062Den 1536 1172 643 := @join r2062Packed 2062 r2062Den 1536 768 404 618 25 r2062Part2 r2062Part3
private theorem r2062S0N2708 : Budget r2062Packed 2062 r2062Den 0 2708 739 := @join r2062Packed 2062 r2062Den 0 1536 1172 96 643 r2062S0N1536 r2062S1536N1172
theorem r2062 : (∑ j : Row, |coeff 2062 j|) ≤ 8/10^11 :=
  close_row 2062 (p:=r2062Packed) (d:=r2062Den) (b:=739) r2062Bits r2062Scale (by decide) r2062S0N2708
#print axioms r2062
end HopfSpec.MixedReport.FrozenRows.RowBatch
