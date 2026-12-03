import Round2uBatch0706P0
import Round2uBatch0706P1
import Round2uBatch0706P2
import Round2uBatch0706P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0706S0N1536 : Budget r0706Packed 706 r0706Den 0 1536 2580 := @join r0706Packed 706 r0706Den 0 768 768 272 2308 r0706Part0 r0706Part1
private theorem r0706S1536N1172 : Budget r0706Packed 706 r0706Den 1536 1172 2531 := @join r0706Packed 706 r0706Den 1536 768 404 2505 26 r0706Part2 r0706Part3
private theorem r0706S0N2708 : Budget r0706Packed 706 r0706Den 0 2708 5111 := @join r0706Packed 706 r0706Den 0 1536 1172 2580 2531 r0706S0N1536 r0706S1536N1172
theorem r0706 : (∑ j : Row, |coeff 706 j|) ≤ 8/10^11 :=
  close_row 706 (p:=r0706Packed) (d:=r0706Den) (b:=5111) r0706Bits r0706Scale (by decide) r0706S0N2708
#print axioms r0706
end HopfSpec.MixedReport.FrozenRows.RowBatch
