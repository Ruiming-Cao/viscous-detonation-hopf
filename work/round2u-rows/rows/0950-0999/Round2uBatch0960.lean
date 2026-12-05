import Round2uBatch0960P0
import Round2uBatch0960P1
import Round2uBatch0960P2
import Round2uBatch0960P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0960S0N1536 : Budget r0960Packed 960 r0960Den 0 1536 461 := @join r0960Packed 960 r0960Den 0 768 768 48 413 r0960Part0 r0960Part1
private theorem r0960S1536N1172 : Budget r0960Packed 960 r0960Den 1536 1172 618 := @join r0960Packed 960 r0960Den 1536 768 404 593 25 r0960Part2 r0960Part3
private theorem r0960S0N2708 : Budget r0960Packed 960 r0960Den 0 2708 1079 := @join r0960Packed 960 r0960Den 0 1536 1172 461 618 r0960S0N1536 r0960S1536N1172
theorem r0960 : (∑ j : Row, |coeff 960 j|) ≤ 8/10^11 :=
  close_row 960 (p:=r0960Packed) (d:=r0960Den) (b:=1079) r0960Bits r0960Scale (by decide) r0960S0N2708
#print axioms r0960
end HopfSpec.MixedReport.FrozenRows.RowBatch
