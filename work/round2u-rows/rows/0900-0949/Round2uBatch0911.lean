import Round2uBatch0911P0
import Round2uBatch0911P1
import Round2uBatch0911P2
import Round2uBatch0911P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0911S0N1536 : Budget r0911Packed 911 r0911Den 0 1536 681 := @join r0911Packed 911 r0911Den 0 768 768 48 633 r0911Part0 r0911Part1
private theorem r0911S1536N1172 : Budget r0911Packed 911 r0911Den 1536 1172 797 := @join r0911Packed 911 r0911Den 1536 768 404 772 25 r0911Part2 r0911Part3
private theorem r0911S0N2708 : Budget r0911Packed 911 r0911Den 0 2708 1478 := @join r0911Packed 911 r0911Den 0 1536 1172 681 797 r0911S0N1536 r0911S1536N1172
theorem r0911 : (∑ j : Row, |coeff 911 j|) ≤ 8/10^11 :=
  close_row 911 (p:=r0911Packed) (d:=r0911Den) (b:=1478) r0911Bits r0911Scale (by decide) r0911S0N2708
#print axioms r0911
end HopfSpec.MixedReport.FrozenRows.RowBatch
