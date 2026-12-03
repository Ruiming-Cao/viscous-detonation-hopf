import Round2uBatch0725P0
import Round2uBatch0725P1
import Round2uBatch0725P2
import Round2uBatch0725P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0725S0N1536 : Budget r0725Packed 725 r0725Den 0 1536 1485 := @join r0725Packed 725 r0725Den 0 768 768 144 1341 r0725Part0 r0725Part1
private theorem r0725S1536N1172 : Budget r0725Packed 725 r0725Den 1536 1172 1367 := @join r0725Packed 725 r0725Den 1536 768 404 1342 25 r0725Part2 r0725Part3
private theorem r0725S0N2708 : Budget r0725Packed 725 r0725Den 0 2708 2852 := @join r0725Packed 725 r0725Den 0 1536 1172 1485 1367 r0725S0N1536 r0725S1536N1172
theorem r0725 : (∑ j : Row, |coeff 725 j|) ≤ 8/10^11 :=
  close_row 725 (p:=r0725Packed) (d:=r0725Den) (b:=2852) r0725Bits r0725Scale (by decide) r0725S0N2708
#print axioms r0725
end HopfSpec.MixedReport.FrozenRows.RowBatch
