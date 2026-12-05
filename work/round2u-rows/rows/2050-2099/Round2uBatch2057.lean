import Round2uBatch2057P0
import Round2uBatch2057P1
import Round2uBatch2057P2
import Round2uBatch2057P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2057S0N1536 : Budget r2057Packed 2057 r2057Den 0 1536 96 := @join r2057Packed 2057 r2057Den 0 768 768 48 48 r2057Part0 r2057Part1
private theorem r2057S1536N1172 : Budget r2057Packed 2057 r2057Den 1536 1172 311 := @join r2057Packed 2057 r2057Den 1536 768 404 286 25 r2057Part2 r2057Part3
private theorem r2057S0N2708 : Budget r2057Packed 2057 r2057Den 0 2708 407 := @join r2057Packed 2057 r2057Den 0 1536 1172 96 311 r2057S0N1536 r2057S1536N1172
theorem r2057 : (∑ j : Row, |coeff 2057 j|) ≤ 8/10^11 :=
  close_row 2057 (p:=r2057Packed) (d:=r2057Den) (b:=407) r2057Bits r2057Scale (by decide) r2057S0N2708
#print axioms r2057
end HopfSpec.MixedReport.FrozenRows.RowBatch
