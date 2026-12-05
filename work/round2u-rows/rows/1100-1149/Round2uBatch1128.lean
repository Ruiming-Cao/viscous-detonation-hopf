import Round2uBatch1128P0
import Round2uBatch1128P1
import Round2uBatch1128P2
import Round2uBatch1128P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1128S0N1536 : Budget r1128Packed 1128 r1128Den 0 1536 408 := @join r1128Packed 1128 r1128Den 0 768 768 48 360 r1128Part0 r1128Part1
private theorem r1128S1536N1172 : Budget r1128Packed 1128 r1128Den 1536 1172 600 := @join r1128Packed 1128 r1128Den 1536 768 404 575 25 r1128Part2 r1128Part3
private theorem r1128S0N2708 : Budget r1128Packed 1128 r1128Den 0 2708 1008 := @join r1128Packed 1128 r1128Den 0 1536 1172 408 600 r1128S0N1536 r1128S1536N1172
theorem r1128 : (∑ j : Row, |coeff 1128 j|) ≤ 8/10^11 :=
  close_row 1128 (p:=r1128Packed) (d:=r1128Den) (b:=1008) r1128Bits r1128Scale (by decide) r1128S0N2708
#print axioms r1128
end HopfSpec.MixedReport.FrozenRows.RowBatch
