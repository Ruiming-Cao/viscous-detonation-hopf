import Round2uBatch0515P0
import Round2uBatch0515P1
import Round2uBatch0515P2
import Round2uBatch0515P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0515S0N1536 : Budget r0515Packed 515 r0515Den 0 1536 1120 := @join r0515Packed 515 r0515Den 0 768 768 320 800 r0515Part0 r0515Part1
private theorem r0515S1536N1172 : Budget r0515Packed 515 r0515Den 1536 1172 776 := @join r0515Packed 515 r0515Den 1536 768 404 751 25 r0515Part2 r0515Part3
private theorem r0515S0N2708 : Budget r0515Packed 515 r0515Den 0 2708 1896 := @join r0515Packed 515 r0515Den 0 1536 1172 1120 776 r0515S0N1536 r0515S1536N1172
theorem r0515 : (∑ j : Row, |coeff 515 j|) ≤ 8/10^11 :=
  close_row 515 (p:=r0515Packed) (d:=r0515Den) (b:=1896) r0515Bits r0515Scale (by decide) r0515S0N2708
#print axioms r0515
end HopfSpec.MixedReport.FrozenRows.RowBatch
