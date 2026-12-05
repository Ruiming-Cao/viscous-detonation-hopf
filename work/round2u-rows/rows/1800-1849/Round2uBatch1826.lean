import Round2uBatch1826P0
import Round2uBatch1826P1
import Round2uBatch1826P2
import Round2uBatch1826P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1826S0N1536 : Budget r1826Packed 1826 r1826Den 0 1536 96 := @join r1826Packed 1826 r1826Den 0 768 768 48 48 r1826Part0 r1826Part1
private theorem r1826S1536N1172 : Budget r1826Packed 1826 r1826Den 1536 1172 1383 := @join r1826Packed 1826 r1826Den 1536 768 404 1357 26 r1826Part2 r1826Part3
private theorem r1826S0N2708 : Budget r1826Packed 1826 r1826Den 0 2708 1479 := @join r1826Packed 1826 r1826Den 0 1536 1172 96 1383 r1826S0N1536 r1826S1536N1172
theorem r1826 : (∑ j : Row, |coeff 1826 j|) ≤ 8/10^11 :=
  close_row 1826 (p:=r1826Packed) (d:=r1826Den) (b:=1479) r1826Bits r1826Scale (by decide) r1826S0N2708
#print axioms r1826
end HopfSpec.MixedReport.FrozenRows.RowBatch
