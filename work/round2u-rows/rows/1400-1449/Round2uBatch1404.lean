import Round2uBatch1404P0
import Round2uBatch1404P1
import Round2uBatch1404P2
import Round2uBatch1404P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1404S0N1536 : Budget r1404Packed 1404 r1404Den 0 1536 178 := @join r1404Packed 1404 r1404Den 0 768 768 48 130 r1404Part0 r1404Part1
private theorem r1404S1536N1172 : Budget r1404Packed 1404 r1404Den 1536 1172 576 := @join r1404Packed 1404 r1404Den 1536 768 404 551 25 r1404Part2 r1404Part3
private theorem r1404S0N2708 : Budget r1404Packed 1404 r1404Den 0 2708 754 := @join r1404Packed 1404 r1404Den 0 1536 1172 178 576 r1404S0N1536 r1404S1536N1172
theorem r1404 : (∑ j : Row, |coeff 1404 j|) ≤ 8/10^11 :=
  close_row 1404 (p:=r1404Packed) (d:=r1404Den) (b:=754) r1404Bits r1404Scale (by decide) r1404S0N2708
#print axioms r1404
end HopfSpec.MixedReport.FrozenRows.RowBatch
