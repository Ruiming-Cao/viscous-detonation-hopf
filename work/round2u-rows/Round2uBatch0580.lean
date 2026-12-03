import Round2uBatch0580P0
import Round2uBatch0580P1
import Round2uBatch0580P2
import Round2uBatch0580P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0580S0N1536 : Budget r0580Packed 580 r0580Den 0 1536 758 := @join r0580Packed 580 r0580Den 0 768 768 172 586 r0580Part0 r0580Part1
private theorem r0580S1536N1172 : Budget r0580Packed 580 r0580Den 1536 1172 636 := @join r0580Packed 580 r0580Den 1536 768 404 611 25 r0580Part2 r0580Part3
private theorem r0580S0N2708 : Budget r0580Packed 580 r0580Den 0 2708 1394 := @join r0580Packed 580 r0580Den 0 1536 1172 758 636 r0580S0N1536 r0580S1536N1172
theorem r0580 : (∑ j : Row, |coeff 580 j|) ≤ 8/10^11 :=
  close_row 580 (p:=r0580Packed) (d:=r0580Den) (b:=1394) r0580Bits r0580Scale (by decide) r0580S0N2708
#print axioms r0580
end HopfSpec.MixedReport.FrozenRows.RowBatch
