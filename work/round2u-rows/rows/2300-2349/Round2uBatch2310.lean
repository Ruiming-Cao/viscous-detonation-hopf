import Round2uBatch2310P0
import Round2uBatch2310P1
import Round2uBatch2310P2
import Round2uBatch2310P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2310S0N1536 : Budget r2310Packed 2310 r2310Den 0 1536 96 := @join r2310Packed 2310 r2310Den 0 768 768 48 48 r2310Part0 r2310Part1
private theorem r2310S1536N1172 : Budget r2310Packed 2310 r2310Den 1536 1172 413 := @join r2310Packed 2310 r2310Den 1536 768 404 68 345 r2310Part2 r2310Part3
private theorem r2310S0N2708 : Budget r2310Packed 2310 r2310Den 0 2708 509 := @join r2310Packed 2310 r2310Den 0 1536 1172 96 413 r2310S0N1536 r2310S1536N1172
theorem r2310 : (∑ j : Row, |coeff 2310 j|) ≤ 8/10^11 :=
  close_row 2310 (p:=r2310Packed) (d:=r2310Den) (b:=509) r2310Bits r2310Scale (by decide) r2310S0N2708
#print axioms r2310
end HopfSpec.MixedReport.FrozenRows.RowBatch
