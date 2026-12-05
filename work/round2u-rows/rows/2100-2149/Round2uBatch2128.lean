import Round2uBatch2128P0
import Round2uBatch2128P1
import Round2uBatch2128P2
import Round2uBatch2128P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2128S0N1536 : Budget r2128Packed 2128 r2128Den 0 1536 96 := @join r2128Packed 2128 r2128Den 0 768 768 48 48 r2128Part0 r2128Part1
private theorem r2128S1536N1172 : Budget r2128Packed 2128 r2128Den 1536 1172 123 := @join r2128Packed 2128 r2128Den 1536 768 404 98 25 r2128Part2 r2128Part3
private theorem r2128S0N2708 : Budget r2128Packed 2128 r2128Den 0 2708 219 := @join r2128Packed 2128 r2128Den 0 1536 1172 96 123 r2128S0N1536 r2128S1536N1172
theorem r2128 : (∑ j : Row, |coeff 2128 j|) ≤ 8/10^11 :=
  close_row 2128 (p:=r2128Packed) (d:=r2128Den) (b:=219) r2128Bits r2128Scale (by decide) r2128S0N2708
#print axioms r2128
end HopfSpec.MixedReport.FrozenRows.RowBatch
