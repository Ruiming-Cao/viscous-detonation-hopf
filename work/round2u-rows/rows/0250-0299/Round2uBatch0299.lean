import Round2uBatch0299P0
import Round2uBatch0299P1
import Round2uBatch0299P2
import Round2uBatch0299P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0299S0N1536 : Budget r0299Packed 299 r0299Den 0 1536 1274 := @join r0299Packed 299 r0299Den 0 768 768 509 765 r0299Part0 r0299Part1
private theorem r0299S1536N1172 : Budget r0299Packed 299 r0299Den 1536 1172 788 := @join r0299Packed 299 r0299Den 1536 768 404 763 25 r0299Part2 r0299Part3
private theorem r0299S0N2708 : Budget r0299Packed 299 r0299Den 0 2708 2062 := @join r0299Packed 299 r0299Den 0 1536 1172 1274 788 r0299S0N1536 r0299S1536N1172
theorem r0299 : (∑ j : Row, |coeff 299 j|) ≤ 8/10^11 :=
  close_row 299 (p:=r0299Packed) (d:=r0299Den) (b:=2062) r0299Bits r0299Scale (by decide) r0299S0N2708
#print axioms r0299
end HopfSpec.MixedReport.FrozenRows.RowBatch
