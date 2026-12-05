import Round2uBatch0804P0
import Round2uBatch0804P1
import Round2uBatch0804P2
import Round2uBatch0804P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0804S0N1536 : Budget r0804Packed 804 r0804Den 0 1536 604 := @join r0804Packed 804 r0804Den 0 768 768 48 556 r0804Part0 r0804Part1
private theorem r0804S1536N1172 : Budget r0804Packed 804 r0804Den 1536 1172 606 := @join r0804Packed 804 r0804Den 1536 768 404 581 25 r0804Part2 r0804Part3
private theorem r0804S0N2708 : Budget r0804Packed 804 r0804Den 0 2708 1210 := @join r0804Packed 804 r0804Den 0 1536 1172 604 606 r0804S0N1536 r0804S1536N1172
theorem r0804 : (∑ j : Row, |coeff 804 j|) ≤ 8/10^11 :=
  close_row 804 (p:=r0804Packed) (d:=r0804Den) (b:=1210) r0804Bits r0804Scale (by decide) r0804S0N2708
#print axioms r0804
end HopfSpec.MixedReport.FrozenRows.RowBatch
