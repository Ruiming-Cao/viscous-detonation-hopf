import Round2uBatch0482P0
import Round2uBatch0482P1
import Round2uBatch0482P2
import Round2uBatch0482P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0482S0N1536 : Budget r0482Packed 482 r0482Den 0 1536 3342 := @join r0482Packed 482 r0482Den 0 768 768 899 2443 r0482Part0 r0482Part1
private theorem r0482S1536N1172 : Budget r0482Packed 482 r0482Den 1536 1172 2164 := @join r0482Packed 482 r0482Den 1536 768 404 2139 25 r0482Part2 r0482Part3
private theorem r0482S0N2708 : Budget r0482Packed 482 r0482Den 0 2708 5506 := @join r0482Packed 482 r0482Den 0 1536 1172 3342 2164 r0482S0N1536 r0482S1536N1172
theorem r0482 : (∑ j : Row, |coeff 482 j|) ≤ 8/10^11 :=
  close_row 482 (p:=r0482Packed) (d:=r0482Den) (b:=5506) r0482Bits r0482Scale (by decide) r0482S0N2708
#print axioms r0482
end HopfSpec.MixedReport.FrozenRows.RowBatch
