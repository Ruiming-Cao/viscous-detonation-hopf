import Round2uBatch2194P0
import Round2uBatch2194P1
import Round2uBatch2194P2
import Round2uBatch2194P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2194S0N1536 : Budget r2194Packed 2194 r2194Den 0 1536 96 := @join r2194Packed 2194 r2194Den 0 768 768 48 48 r2194Part0 r2194Part1
private theorem r2194S1536N1172 : Budget r2194Packed 2194 r2194Den 1536 1172 271 := @join r2194Packed 2194 r2194Den 1536 768 404 240 31 r2194Part2 r2194Part3
private theorem r2194S0N2708 : Budget r2194Packed 2194 r2194Den 0 2708 367 := @join r2194Packed 2194 r2194Den 0 1536 1172 96 271 r2194S0N1536 r2194S1536N1172
theorem r2194 : (∑ j : Row, |coeff 2194 j|) ≤ 8/10^11 :=
  close_row 2194 (p:=r2194Packed) (d:=r2194Den) (b:=367) r2194Bits r2194Scale (by decide) r2194S0N2708
#print axioms r2194
end HopfSpec.MixedReport.FrozenRows.RowBatch
