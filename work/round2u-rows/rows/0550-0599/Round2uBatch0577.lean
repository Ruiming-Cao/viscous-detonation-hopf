import Round2uBatch0577P0
import Round2uBatch0577P1
import Round2uBatch0577P2
import Round2uBatch0577P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0577S0N1536 : Budget r0577Packed 577 r0577Den 0 1536 1722 := @join r0577Packed 577 r0577Den 0 768 768 380 1342 r0577Part0 r0577Part1
private theorem r0577S1536N1172 : Budget r0577Packed 577 r0577Den 1536 1172 1410 := @join r0577Packed 577 r0577Den 1536 768 404 1385 25 r0577Part2 r0577Part3
private theorem r0577S0N2708 : Budget r0577Packed 577 r0577Den 0 2708 3132 := @join r0577Packed 577 r0577Den 0 1536 1172 1722 1410 r0577S0N1536 r0577S1536N1172
theorem r0577 : (∑ j : Row, |coeff 577 j|) ≤ 8/10^11 :=
  close_row 577 (p:=r0577Packed) (d:=r0577Den) (b:=3132) r0577Bits r0577Scale (by decide) r0577S0N2708
#print axioms r0577
end HopfSpec.MixedReport.FrozenRows.RowBatch
