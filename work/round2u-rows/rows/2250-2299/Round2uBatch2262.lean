import Round2uBatch2262P0
import Round2uBatch2262P1
import Round2uBatch2262P2
import Round2uBatch2262P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2262S0N1536 : Budget r2262Packed 2262 r2262Den 0 1536 96 := @join r2262Packed 2262 r2262Den 0 768 768 48 48 r2262Part0 r2262Part1
private theorem r2262S1536N1172 : Budget r2262Packed 2262 r2262Den 1536 1172 262 := @join r2262Packed 2262 r2262Den 1536 768 404 156 106 r2262Part2 r2262Part3
private theorem r2262S0N2708 : Budget r2262Packed 2262 r2262Den 0 2708 358 := @join r2262Packed 2262 r2262Den 0 1536 1172 96 262 r2262S0N1536 r2262S1536N1172
theorem r2262 : (∑ j : Row, |coeff 2262 j|) ≤ 8/10^11 :=
  close_row 2262 (p:=r2262Packed) (d:=r2262Den) (b:=358) r2262Bits r2262Scale (by decide) r2262S0N2708
#print axioms r2262
end HopfSpec.MixedReport.FrozenRows.RowBatch
