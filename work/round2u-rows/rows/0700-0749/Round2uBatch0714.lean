import Round2uBatch0714P0
import Round2uBatch0714P1
import Round2uBatch0714P2
import Round2uBatch0714P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0714S0N1536 : Budget r0714Packed 714 r0714Den 0 1536 2500 := @join r0714Packed 714 r0714Den 0 768 768 245 2255 r0714Part0 r0714Part1
private theorem r0714S1536N1172 : Budget r0714Packed 714 r0714Den 1536 1172 2287 := @join r0714Packed 714 r0714Den 1536 768 404 2262 25 r0714Part2 r0714Part3
private theorem r0714S0N2708 : Budget r0714Packed 714 r0714Den 0 2708 4787 := @join r0714Packed 714 r0714Den 0 1536 1172 2500 2287 r0714S0N1536 r0714S1536N1172
theorem r0714 : (∑ j : Row, |coeff 714 j|) ≤ 8/10^11 :=
  close_row 714 (p:=r0714Packed) (d:=r0714Den) (b:=4787) r0714Bits r0714Scale (by decide) r0714S0N2708
#print axioms r0714
end HopfSpec.MixedReport.FrozenRows.RowBatch
