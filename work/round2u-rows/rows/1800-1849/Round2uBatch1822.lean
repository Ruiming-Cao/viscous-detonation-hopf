import Round2uBatch1822P0
import Round2uBatch1822P1
import Round2uBatch1822P2
import Round2uBatch1822P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1822S0N1536 : Budget r1822Packed 1822 r1822Den 0 1536 96 := @join r1822Packed 1822 r1822Den 0 768 768 48 48 r1822Part0 r1822Part1
private theorem r1822S1536N1172 : Budget r1822Packed 1822 r1822Den 1536 1172 1250 := @join r1822Packed 1822 r1822Den 1536 768 404 1224 26 r1822Part2 r1822Part3
private theorem r1822S0N2708 : Budget r1822Packed 1822 r1822Den 0 2708 1346 := @join r1822Packed 1822 r1822Den 0 1536 1172 96 1250 r1822S0N1536 r1822S1536N1172
theorem r1822 : (∑ j : Row, |coeff 1822 j|) ≤ 8/10^11 :=
  close_row 1822 (p:=r1822Packed) (d:=r1822Den) (b:=1346) r1822Bits r1822Scale (by decide) r1822S0N2708
#print axioms r1822
end HopfSpec.MixedReport.FrozenRows.RowBatch
