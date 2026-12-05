import Round2uBatch0812P0
import Round2uBatch0812P1
import Round2uBatch0812P2
import Round2uBatch0812P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0812S0N1536 : Budget r0812Packed 812 r0812Den 0 1536 578 := @join r0812Packed 812 r0812Den 0 768 768 48 530 r0812Part0 r0812Part1
private theorem r0812S1536N1172 : Budget r0812Packed 812 r0812Den 1536 1172 610 := @join r0812Packed 812 r0812Den 1536 768 404 585 25 r0812Part2 r0812Part3
private theorem r0812S0N2708 : Budget r0812Packed 812 r0812Den 0 2708 1188 := @join r0812Packed 812 r0812Den 0 1536 1172 578 610 r0812S0N1536 r0812S1536N1172
theorem r0812 : (∑ j : Row, |coeff 812 j|) ≤ 8/10^11 :=
  close_row 812 (p:=r0812Packed) (d:=r0812Den) (b:=1188) r0812Bits r0812Scale (by decide) r0812S0N2708
#print axioms r0812
end HopfSpec.MixedReport.FrozenRows.RowBatch
