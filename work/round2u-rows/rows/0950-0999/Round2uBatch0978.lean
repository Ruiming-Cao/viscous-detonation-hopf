import Round2uBatch0978P0
import Round2uBatch0978P1
import Round2uBatch0978P2
import Round2uBatch0978P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0978S0N1536 : Budget r0978Packed 978 r0978Den 0 1536 1891 := @join r0978Packed 978 r0978Den 0 768 768 48 1843 r0978Part0 r0978Part1
private theorem r0978S1536N1172 : Budget r0978Packed 978 r0978Den 1536 1172 2344 := @join r0978Packed 978 r0978Den 1536 768 404 2318 26 r0978Part2 r0978Part3
private theorem r0978S0N2708 : Budget r0978Packed 978 r0978Den 0 2708 4235 := @join r0978Packed 978 r0978Den 0 1536 1172 1891 2344 r0978S0N1536 r0978S1536N1172
theorem r0978 : (∑ j : Row, |coeff 978 j|) ≤ 8/10^11 :=
  close_row 978 (p:=r0978Packed) (d:=r0978Den) (b:=4235) r0978Bits r0978Scale (by decide) r0978S0N2708
#print axioms r0978
end HopfSpec.MixedReport.FrozenRows.RowBatch
