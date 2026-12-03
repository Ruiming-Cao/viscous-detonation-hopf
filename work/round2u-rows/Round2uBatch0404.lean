import Round2uBatch0404P0
import Round2uBatch0404P1
import Round2uBatch0404P2
import Round2uBatch0404P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0404S0N1536 : Budget r0404Packed 404 r0404Den 0 1536 839 := @join r0404Packed 404 r0404Den 0 768 768 289 550 r0404Part0 r0404Part1
private theorem r0404S1536N1172 : Budget r0404Packed 404 r0404Den 1536 1172 634 := @join r0404Packed 404 r0404Den 1536 768 404 609 25 r0404Part2 r0404Part3
private theorem r0404S0N2708 : Budget r0404Packed 404 r0404Den 0 2708 1473 := @join r0404Packed 404 r0404Den 0 1536 1172 839 634 r0404S0N1536 r0404S1536N1172
theorem r0404 : (∑ j : Row, |coeff 404 j|) ≤ 8/10^11 :=
  close_row 404 (p:=r0404Packed) (d:=r0404Den) (b:=1473) r0404Bits r0404Scale (by decide) r0404S0N2708
#print axioms r0404
end HopfSpec.MixedReport.FrozenRows.RowBatch
