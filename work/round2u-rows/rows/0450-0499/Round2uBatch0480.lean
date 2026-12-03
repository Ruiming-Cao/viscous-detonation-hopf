import Round2uBatch0480P0
import Round2uBatch0480P1
import Round2uBatch0480P2
import Round2uBatch0480P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0480S0N1536 : Budget r0480Packed 480 r0480Den 0 1536 799 := @join r0480Packed 480 r0480Den 0 768 768 239 560 r0480Part0 r0480Part1
private theorem r0480S1536N1172 : Budget r0480Packed 480 r0480Den 1536 1172 640 := @join r0480Packed 480 r0480Den 1536 768 404 615 25 r0480Part2 r0480Part3
private theorem r0480S0N2708 : Budget r0480Packed 480 r0480Den 0 2708 1439 := @join r0480Packed 480 r0480Den 0 1536 1172 799 640 r0480S0N1536 r0480S1536N1172
theorem r0480 : (∑ j : Row, |coeff 480 j|) ≤ 8/10^11 :=
  close_row 480 (p:=r0480Packed) (d:=r0480Den) (b:=1439) r0480Bits r0480Scale (by decide) r0480S0N2708
#print axioms r0480
end HopfSpec.MixedReport.FrozenRows.RowBatch
