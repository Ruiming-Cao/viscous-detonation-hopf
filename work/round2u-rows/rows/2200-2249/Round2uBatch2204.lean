import Round2uBatch2204P0
import Round2uBatch2204P1
import Round2uBatch2204P2
import Round2uBatch2204P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2204S0N1536 : Budget r2204Packed 2204 r2204Den 0 1536 96 := @join r2204Packed 2204 r2204Den 0 768 768 48 48 r2204Part0 r2204Part1
private theorem r2204S1536N1172 : Budget r2204Packed 2204 r2204Den 1536 1172 106 := @join r2204Packed 2204 r2204Den 1536 768 404 81 25 r2204Part2 r2204Part3
private theorem r2204S0N2708 : Budget r2204Packed 2204 r2204Den 0 2708 202 := @join r2204Packed 2204 r2204Den 0 1536 1172 96 106 r2204S0N1536 r2204S1536N1172
theorem r2204 : (∑ j : Row, |coeff 2204 j|) ≤ 8/10^11 :=
  close_row 2204 (p:=r2204Packed) (d:=r2204Den) (b:=202) r2204Bits r2204Scale (by decide) r2204S0N2708
#print axioms r2204
end HopfSpec.MixedReport.FrozenRows.RowBatch
