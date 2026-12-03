import Round2uBatch0278P0
import Round2uBatch0278P1
import Round2uBatch0278P2
import Round2uBatch0278P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0278S0N1536 : Budget r0278Packed 278 r0278Den 0 1536 3893 := @join r0278Packed 278 r0278Den 0 768 768 1508 2385 r0278Part0 r0278Part1
private theorem r0278S1536N1172 : Budget r0278Packed 278 r0278Den 1536 1172 2242 := @join r0278Packed 278 r0278Den 1536 768 404 2215 27 r0278Part2 r0278Part3
private theorem r0278S0N2708 : Budget r0278Packed 278 r0278Den 0 2708 6135 := @join r0278Packed 278 r0278Den 0 1536 1172 3893 2242 r0278S0N1536 r0278S1536N1172
theorem r0278 : (∑ j : Row, |coeff 278 j|) ≤ 8/10^11 :=
  close_row 278 (p:=r0278Packed) (d:=r0278Den) (b:=6135) r0278Bits r0278Scale (by decide) r0278S0N2708
#print axioms r0278
end HopfSpec.MixedReport.FrozenRows.RowBatch
