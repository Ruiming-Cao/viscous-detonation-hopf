import Round2uBatch0798P0
import Round2uBatch0798P1
import Round2uBatch0798P2
import Round2uBatch0798P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0798S0N1536 : Budget r0798Packed 798 r0798Den 0 1536 2292 := @join r0798Packed 798 r0798Den 0 768 768 48 2244 r0798Part0 r0798Part1
private theorem r0798S1536N1172 : Budget r0798Packed 798 r0798Den 1536 1172 2300 := @join r0798Packed 798 r0798Den 1536 768 404 2275 25 r0798Part2 r0798Part3
private theorem r0798S0N2708 : Budget r0798Packed 798 r0798Den 0 2708 4592 := @join r0798Packed 798 r0798Den 0 1536 1172 2292 2300 r0798S0N1536 r0798S1536N1172
theorem r0798 : (∑ j : Row, |coeff 798 j|) ≤ 8/10^11 :=
  close_row 798 (p:=r0798Packed) (d:=r0798Den) (b:=4592) r0798Bits r0798Scale (by decide) r0798S0N2708
#print axioms r0798
end HopfSpec.MixedReport.FrozenRows.RowBatch
