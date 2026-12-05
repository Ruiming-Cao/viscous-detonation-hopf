import Round2uBatch2173P0
import Round2uBatch2173P1
import Round2uBatch2173P2
import Round2uBatch2173P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2173S0N1536 : Budget r2173Packed 2173 r2173Den 0 1536 96 := @join r2173Packed 2173 r2173Den 0 768 768 48 48 r2173Part0 r2173Part1
private theorem r2173S1536N1172 : Budget r2173Packed 2173 r2173Den 1536 1172 178 := @join r2173Packed 2173 r2173Den 1536 768 404 152 26 r2173Part2 r2173Part3
private theorem r2173S0N2708 : Budget r2173Packed 2173 r2173Den 0 2708 274 := @join r2173Packed 2173 r2173Den 0 1536 1172 96 178 r2173S0N1536 r2173S1536N1172
theorem r2173 : (∑ j : Row, |coeff 2173 j|) ≤ 8/10^11 :=
  close_row 2173 (p:=r2173Packed) (d:=r2173Den) (b:=274) r2173Bits r2173Scale (by decide) r2173S0N2708
#print axioms r2173
end HopfSpec.MixedReport.FrozenRows.RowBatch
