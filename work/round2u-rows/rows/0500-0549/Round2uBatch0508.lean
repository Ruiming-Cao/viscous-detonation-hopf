import Round2uBatch0508P0
import Round2uBatch0508P1
import Round2uBatch0508P2
import Round2uBatch0508P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0508S0N1536 : Budget r0508Packed 508 r0508Den 0 1536 797 := @join r0508Packed 508 r0508Den 0 768 768 222 575 r0508Part0 r0508Part1
private theorem r0508S1536N1172 : Budget r0508Packed 508 r0508Den 1536 1172 628 := @join r0508Packed 508 r0508Den 1536 768 404 603 25 r0508Part2 r0508Part3
private theorem r0508S0N2708 : Budget r0508Packed 508 r0508Den 0 2708 1425 := @join r0508Packed 508 r0508Den 0 1536 1172 797 628 r0508S0N1536 r0508S1536N1172
theorem r0508 : (∑ j : Row, |coeff 508 j|) ≤ 8/10^11 :=
  close_row 508 (p:=r0508Packed) (d:=r0508Den) (b:=1425) r0508Bits r0508Scale (by decide) r0508S0N2708
#print axioms r0508
end HopfSpec.MixedReport.FrozenRows.RowBatch
