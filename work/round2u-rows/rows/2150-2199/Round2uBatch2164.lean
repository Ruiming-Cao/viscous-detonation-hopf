import Round2uBatch2164P0
import Round2uBatch2164P1
import Round2uBatch2164P2
import Round2uBatch2164P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2164S0N1536 : Budget r2164Packed 2164 r2164Den 0 1536 96 := @join r2164Packed 2164 r2164Den 0 768 768 48 48 r2164Part0 r2164Part1
private theorem r2164S1536N1172 : Budget r2164Packed 2164 r2164Den 1536 1172 105 := @join r2164Packed 2164 r2164Den 1536 768 404 80 25 r2164Part2 r2164Part3
private theorem r2164S0N2708 : Budget r2164Packed 2164 r2164Den 0 2708 201 := @join r2164Packed 2164 r2164Den 0 1536 1172 96 105 r2164S0N1536 r2164S1536N1172
theorem r2164 : (∑ j : Row, |coeff 2164 j|) ≤ 8/10^11 :=
  close_row 2164 (p:=r2164Packed) (d:=r2164Den) (b:=201) r2164Bits r2164Scale (by decide) r2164S0N2708
#print axioms r2164
end HopfSpec.MixedReport.FrozenRows.RowBatch
