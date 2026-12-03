import Round2uBatch0053P0
import Round2uBatch0053P1
import Round2uBatch0053P2
import Round2uBatch0053P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0053S0N1536 : Budget r0053Packed 53 r0053Den 0 1536 2517 := @join r0053Packed 53 r0053Den 0 768 768 1189 1328 r0053Part0 r0053Part1
private theorem r0053S1536N1172 : Budget r0053Packed 53 r0053Den 1536 1172 1420 := @join r0053Packed 53 r0053Den 1536 768 404 1395 25 r0053Part2 r0053Part3
private theorem r0053S0N2708 : Budget r0053Packed 53 r0053Den 0 2708 3937 := @join r0053Packed 53 r0053Den 0 1536 1172 2517 1420 r0053S0N1536 r0053S1536N1172
theorem r0053 : (∑ j : Row, |coeff 53 j|) ≤ 8/10^11 :=
  close_row 53 (p:=r0053Packed) (d:=r0053Den) (b:=3937) r0053Bits r0053Scale (by decide) r0053S0N2708
#print axioms r0053
end HopfSpec.MixedReport.FrozenRows.RowBatch
