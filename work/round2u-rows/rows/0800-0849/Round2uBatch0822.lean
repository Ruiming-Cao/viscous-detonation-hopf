import Round2uBatch0822P0
import Round2uBatch0822P1
import Round2uBatch0822P2
import Round2uBatch0822P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0822S0N1536 : Budget r0822Packed 822 r0822Den 0 1536 2300 := @join r0822Packed 822 r0822Den 0 768 768 48 2252 r0822Part0 r0822Part1
private theorem r0822S1536N1172 : Budget r0822Packed 822 r0822Den 1536 1172 2163 := @join r0822Packed 822 r0822Den 1536 768 404 2137 26 r0822Part2 r0822Part3
private theorem r0822S0N2708 : Budget r0822Packed 822 r0822Den 0 2708 4463 := @join r0822Packed 822 r0822Den 0 1536 1172 2300 2163 r0822S0N1536 r0822S1536N1172
theorem r0822 : (∑ j : Row, |coeff 822 j|) ≤ 8/10^11 :=
  close_row 822 (p:=r0822Packed) (d:=r0822Den) (b:=4463) r0822Bits r0822Scale (by decide) r0822S0N2708
#print axioms r0822
end HopfSpec.MixedReport.FrozenRows.RowBatch
