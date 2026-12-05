import Round2uBatch1688P0
import Round2uBatch1688P1
import Round2uBatch1688P2
import Round2uBatch1688P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1688S0N1536 : Budget r1688Packed 1688 r1688Den 0 1536 96 := @join r1688Packed 1688 r1688Den 0 768 768 48 48 r1688Part0 r1688Part1
private theorem r1688S1536N1172 : Budget r1688Packed 1688 r1688Den 1536 1172 503 := @join r1688Packed 1688 r1688Den 1536 768 404 478 25 r1688Part2 r1688Part3
private theorem r1688S0N2708 : Budget r1688Packed 1688 r1688Den 0 2708 599 := @join r1688Packed 1688 r1688Den 0 1536 1172 96 503 r1688S0N1536 r1688S1536N1172
theorem r1688 : (∑ j : Row, |coeff 1688 j|) ≤ 8/10^11 :=
  close_row 1688 (p:=r1688Packed) (d:=r1688Den) (b:=599) r1688Bits r1688Scale (by decide) r1688S0N2708
#print axioms r1688
end HopfSpec.MixedReport.FrozenRows.RowBatch
