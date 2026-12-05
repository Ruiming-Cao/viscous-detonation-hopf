import Round2uBatch2175P0
import Round2uBatch2175P1
import Round2uBatch2175P2
import Round2uBatch2175P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2175S0N1536 : Budget r2175Packed 2175 r2175Den 0 1536 96 := @join r2175Packed 2175 r2175Den 0 768 768 48 48 r2175Part0 r2175Part1
private theorem r2175S1536N1172 : Budget r2175Packed 2175 r2175Den 1536 1172 145 := @join r2175Packed 2175 r2175Den 1536 768 404 120 25 r2175Part2 r2175Part3
private theorem r2175S0N2708 : Budget r2175Packed 2175 r2175Den 0 2708 241 := @join r2175Packed 2175 r2175Den 0 1536 1172 96 145 r2175S0N1536 r2175S1536N1172
theorem r2175 : (∑ j : Row, |coeff 2175 j|) ≤ 8/10^11 :=
  close_row 2175 (p:=r2175Packed) (d:=r2175Den) (b:=241) r2175Bits r2175Scale (by decide) r2175S0N2708
#print axioms r2175
end HopfSpec.MixedReport.FrozenRows.RowBatch
