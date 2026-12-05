import Round2uBatch1262P0
import Round2uBatch1262P1
import Round2uBatch1262P2
import Round2uBatch1262P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1262S0N1536 : Budget r1262Packed 1262 r1262Den 0 1536 932 := @join r1262Packed 1262 r1262Den 0 768 768 48 884 r1262Part0 r1262Part1
private theorem r1262S1536N1172 : Budget r1262Packed 1262 r1262Den 1536 1172 2322 := @join r1262Packed 1262 r1262Den 1536 768 404 2296 26 r1262Part2 r1262Part3
private theorem r1262S0N2708 : Budget r1262Packed 1262 r1262Den 0 2708 3254 := @join r1262Packed 1262 r1262Den 0 1536 1172 932 2322 r1262S0N1536 r1262S1536N1172
theorem r1262 : (∑ j : Row, |coeff 1262 j|) ≤ 8/10^11 :=
  close_row 1262 (p:=r1262Packed) (d:=r1262Den) (b:=3254) r1262Bits r1262Scale (by decide) r1262S0N2708
#print axioms r1262
end HopfSpec.MixedReport.FrozenRows.RowBatch
