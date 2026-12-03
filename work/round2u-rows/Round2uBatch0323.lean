import Round2uBatch0323P0
import Round2uBatch0323P1
import Round2uBatch0323P2
import Round2uBatch0323P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0323S0N1536 : Budget r0323Packed 323 r0323Den 0 1536 1270 := @join r0323Packed 323 r0323Den 0 768 768 499 771 r0323Part0 r0323Part1
private theorem r0323S1536N1172 : Budget r0323Packed 323 r0323Den 1536 1172 785 := @join r0323Packed 323 r0323Den 1536 768 404 760 25 r0323Part2 r0323Part3
private theorem r0323S0N2708 : Budget r0323Packed 323 r0323Den 0 2708 2055 := @join r0323Packed 323 r0323Den 0 1536 1172 1270 785 r0323S0N1536 r0323S1536N1172
theorem r0323 : (∑ j : Row, |coeff 323 j|) ≤ 8/10^11 :=
  close_row 323 (p:=r0323Packed) (d:=r0323Den) (b:=2055) r0323Bits r0323Scale (by decide) r0323S0N2708
#print axioms r0323
end HopfSpec.MixedReport.FrozenRows.RowBatch
