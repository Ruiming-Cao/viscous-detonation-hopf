import Round2uBatch1725P0
import Round2uBatch1725P1
import Round2uBatch1725P2
import Round2uBatch1725P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1725S0N1536 : Budget r1725Packed 1725 r1725Den 0 1536 96 := @join r1725Packed 1725 r1725Den 0 768 768 48 48 r1725Part0 r1725Part1
private theorem r1725S1536N1172 : Budget r1725Packed 1725 r1725Den 1536 1172 1052 := @join r1725Packed 1725 r1725Den 1536 768 404 1027 25 r1725Part2 r1725Part3
private theorem r1725S0N2708 : Budget r1725Packed 1725 r1725Den 0 2708 1148 := @join r1725Packed 1725 r1725Den 0 1536 1172 96 1052 r1725S0N1536 r1725S1536N1172
theorem r1725 : (∑ j : Row, |coeff 1725 j|) ≤ 8/10^11 :=
  close_row 1725 (p:=r1725Packed) (d:=r1725Den) (b:=1148) r1725Bits r1725Scale (by decide) r1725S0N2708
#print axioms r1725
end HopfSpec.MixedReport.FrozenRows.RowBatch
