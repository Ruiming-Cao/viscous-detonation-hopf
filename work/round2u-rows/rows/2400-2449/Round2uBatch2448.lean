import Round2uBatch2448P0
import Round2uBatch2448P1
import Round2uBatch2448P2
import Round2uBatch2448P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2448S0N1536 : Budget r2448Packed 2448 r2448Den 0 1536 96 := @join r2448Packed 2448 r2448Den 0 768 768 48 48 r2448Part0 r2448Part1
private theorem r2448S1536N1172 : Budget r2448Packed 2448 r2448Den 1536 1172 868 := @join r2448Packed 2448 r2448Den 1536 768 404 48 820 r2448Part2 r2448Part3
private theorem r2448S0N2708 : Budget r2448Packed 2448 r2448Den 0 2708 964 := @join r2448Packed 2448 r2448Den 0 1536 1172 96 868 r2448S0N1536 r2448S1536N1172
theorem r2448 : (∑ j : Row, |coeff 2448 j|) ≤ 8/10^11 :=
  close_row 2448 (p:=r2448Packed) (d:=r2448Den) (b:=964) r2448Bits r2448Scale (by decide) r2448S0N2708
#print axioms r2448
end HopfSpec.MixedReport.FrozenRows.RowBatch
