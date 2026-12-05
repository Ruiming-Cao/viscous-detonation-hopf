import Round2uBatch2252P0
import Round2uBatch2252P1
import Round2uBatch2252P2
import Round2uBatch2252P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2252S0N1536 : Budget r2252Packed 2252 r2252Den 0 1536 96 := @join r2252Packed 2252 r2252Den 0 768 768 48 48 r2252Part0 r2252Part1
private theorem r2252S1536N1172 : Budget r2252Packed 2252 r2252Den 1536 1172 105 := @join r2252Packed 2252 r2252Den 1536 768 404 70 35 r2252Part2 r2252Part3
private theorem r2252S0N2708 : Budget r2252Packed 2252 r2252Den 0 2708 201 := @join r2252Packed 2252 r2252Den 0 1536 1172 96 105 r2252S0N1536 r2252S1536N1172
theorem r2252 : (∑ j : Row, |coeff 2252 j|) ≤ 8/10^11 :=
  close_row 2252 (p:=r2252Packed) (d:=r2252Den) (b:=201) r2252Bits r2252Scale (by decide) r2252S0N2708
#print axioms r2252
end HopfSpec.MixedReport.FrozenRows.RowBatch
