import Round2uBatch0164P0
import Round2uBatch0164P1
import Round2uBatch0164P2
import Round2uBatch0164P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0164S0N1536 : Budget r0164Packed 164 r0164Den 0 1536 1020 := @join r0164Packed 164 r0164Den 0 768 768 436 584 r0164Part0 r0164Part1
private theorem r0164S1536N1172 : Budget r0164Packed 164 r0164Den 1536 1172 640 := @join r0164Packed 164 r0164Den 1536 768 404 615 25 r0164Part2 r0164Part3
private theorem r0164S0N2708 : Budget r0164Packed 164 r0164Den 0 2708 1660 := @join r0164Packed 164 r0164Den 0 1536 1172 1020 640 r0164S0N1536 r0164S1536N1172
theorem r0164 : (∑ j : Row, |coeff 164 j|) ≤ 8/10^11 :=
  close_row 164 (p:=r0164Packed) (d:=r0164Den) (b:=1660) r0164Bits r0164Scale (by decide) r0164S0N2708
#print axioms r0164
end HopfSpec.MixedReport.FrozenRows.RowBatch
