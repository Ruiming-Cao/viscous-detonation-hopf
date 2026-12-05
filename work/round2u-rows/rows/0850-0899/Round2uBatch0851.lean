import Round2uBatch0851P0
import Round2uBatch0851P1
import Round2uBatch0851P2
import Round2uBatch0851P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0851S0N1536 : Budget r0851Packed 851 r0851Den 0 1536 844 := @join r0851Packed 851 r0851Den 0 768 768 48 796 r0851Part0 r0851Part1
private theorem r0851S1536N1172 : Budget r0851Packed 851 r0851Den 1536 1172 812 := @join r0851Packed 851 r0851Den 1536 768 404 787 25 r0851Part2 r0851Part3
private theorem r0851S0N2708 : Budget r0851Packed 851 r0851Den 0 2708 1656 := @join r0851Packed 851 r0851Den 0 1536 1172 844 812 r0851S0N1536 r0851S1536N1172
theorem r0851 : (∑ j : Row, |coeff 851 j|) ≤ 8/10^11 :=
  close_row 851 (p:=r0851Packed) (d:=r0851Den) (b:=1656) r0851Bits r0851Scale (by decide) r0851S0N2708
#print axioms r0851
end HopfSpec.MixedReport.FrozenRows.RowBatch
