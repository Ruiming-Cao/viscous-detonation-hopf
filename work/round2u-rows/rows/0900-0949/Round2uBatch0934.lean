import Round2uBatch0934P0
import Round2uBatch0934P1
import Round2uBatch0934P2
import Round2uBatch0934P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0934S0N1536 : Budget r0934Packed 934 r0934Den 0 1536 1806 := @join r0934Packed 934 r0934Den 0 768 768 48 1758 r0934Part0 r0934Part1
private theorem r0934S1536N1172 : Budget r0934Packed 934 r0934Den 1536 1172 2289 := @join r0934Packed 934 r0934Den 1536 768 404 2263 26 r0934Part2 r0934Part3
private theorem r0934S0N2708 : Budget r0934Packed 934 r0934Den 0 2708 4095 := @join r0934Packed 934 r0934Den 0 1536 1172 1806 2289 r0934S0N1536 r0934S1536N1172
theorem r0934 : (∑ j : Row, |coeff 934 j|) ≤ 8/10^11 :=
  close_row 934 (p:=r0934Packed) (d:=r0934Den) (b:=4095) r0934Bits r0934Scale (by decide) r0934S0N2708
#print axioms r0934
end HopfSpec.MixedReport.FrozenRows.RowBatch
