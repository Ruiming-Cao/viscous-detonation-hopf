import Round2uBatch2302P0
import Round2uBatch2302P1
import Round2uBatch2302P2
import Round2uBatch2302P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2302S0N1536 : Budget r2302Packed 2302 r2302Den 0 1536 96 := @join r2302Packed 2302 r2302Den 0 768 768 48 48 r2302Part0 r2302Part1
private theorem r2302S1536N1172 : Budget r2302Packed 2302 r2302Den 1536 1172 347 := @join r2302Packed 2302 r2302Den 1536 768 404 89 258 r2302Part2 r2302Part3
private theorem r2302S0N2708 : Budget r2302Packed 2302 r2302Den 0 2708 443 := @join r2302Packed 2302 r2302Den 0 1536 1172 96 347 r2302S0N1536 r2302S1536N1172
theorem r2302 : (∑ j : Row, |coeff 2302 j|) ≤ 8/10^11 :=
  close_row 2302 (p:=r2302Packed) (d:=r2302Den) (b:=443) r2302Bits r2302Scale (by decide) r2302S0N2708
#print axioms r2302
end HopfSpec.MixedReport.FrozenRows.RowBatch
