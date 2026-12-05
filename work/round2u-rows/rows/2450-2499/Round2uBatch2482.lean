import Round2uBatch2482P0
import Round2uBatch2482P1
import Round2uBatch2482P2
import Round2uBatch2482P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2482S0N1536 : Budget r2482Packed 2482 r2482Den 0 1536 96 := @join r2482Packed 2482 r2482Den 0 768 768 48 48 r2482Part0 r2482Part1
private theorem r2482S1536N1172 : Budget r2482Packed 2482 r2482Den 1536 1172 5625 := @join r2482Packed 2482 r2482Den 1536 768 404 48 5577 r2482Part2 r2482Part3
private theorem r2482S0N2708 : Budget r2482Packed 2482 r2482Den 0 2708 5721 := @join r2482Packed 2482 r2482Den 0 1536 1172 96 5625 r2482S0N1536 r2482S1536N1172
theorem r2482 : (∑ j : Row, |coeff 2482 j|) ≤ 8/10^11 :=
  close_row 2482 (p:=r2482Packed) (d:=r2482Den) (b:=5721) r2482Bits r2482Scale (by decide) r2482S0N2708
#print axioms r2482
end HopfSpec.MixedReport.FrozenRows.RowBatch
