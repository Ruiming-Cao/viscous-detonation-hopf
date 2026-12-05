import Round2uBatch2089P0
import Round2uBatch2089P1
import Round2uBatch2089P2
import Round2uBatch2089P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2089S0N1536 : Budget r2089Packed 2089 r2089Den 0 1536 96 := @join r2089Packed 2089 r2089Den 0 768 768 48 48 r2089Part0 r2089Part1
private theorem r2089S1536N1172 : Budget r2089Packed 2089 r2089Den 1536 1172 275 := @join r2089Packed 2089 r2089Den 1536 768 404 250 25 r2089Part2 r2089Part3
private theorem r2089S0N2708 : Budget r2089Packed 2089 r2089Den 0 2708 371 := @join r2089Packed 2089 r2089Den 0 1536 1172 96 275 r2089S0N1536 r2089S1536N1172
theorem r2089 : (∑ j : Row, |coeff 2089 j|) ≤ 8/10^11 :=
  close_row 2089 (p:=r2089Packed) (d:=r2089Den) (b:=371) r2089Bits r2089Scale (by decide) r2089S0N2708
#print axioms r2089
end HopfSpec.MixedReport.FrozenRows.RowBatch
