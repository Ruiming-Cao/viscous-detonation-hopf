import Round2uBatch2093P0
import Round2uBatch2093P1
import Round2uBatch2093P2
import Round2uBatch2093P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2093S0N1536 : Budget r2093Packed 2093 r2093Den 0 1536 96 := @join r2093Packed 2093 r2093Den 0 768 768 48 48 r2093Part0 r2093Part1
private theorem r2093S1536N1172 : Budget r2093Packed 2093 r2093Den 1536 1172 307 := @join r2093Packed 2093 r2093Den 1536 768 404 282 25 r2093Part2 r2093Part3
private theorem r2093S0N2708 : Budget r2093Packed 2093 r2093Den 0 2708 403 := @join r2093Packed 2093 r2093Den 0 1536 1172 96 307 r2093S0N1536 r2093S1536N1172
theorem r2093 : (∑ j : Row, |coeff 2093 j|) ≤ 8/10^11 :=
  close_row 2093 (p:=r2093Packed) (d:=r2093Den) (b:=403) r2093Bits r2093Scale (by decide) r2093S0N2708
#print axioms r2093
end HopfSpec.MixedReport.FrozenRows.RowBatch
