import Round2uBatch2036P0
import Round2uBatch2036P1
import Round2uBatch2036P2
import Round2uBatch2036P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2036S0N1536 : Budget r2036Packed 2036 r2036Den 0 1536 96 := @join r2036Packed 2036 r2036Den 0 768 768 48 48 r2036Part0 r2036Part1
private theorem r2036S1536N1172 : Budget r2036Packed 2036 r2036Den 1536 1172 206 := @join r2036Packed 2036 r2036Den 1536 768 404 181 25 r2036Part2 r2036Part3
private theorem r2036S0N2708 : Budget r2036Packed 2036 r2036Den 0 2708 302 := @join r2036Packed 2036 r2036Den 0 1536 1172 96 206 r2036S0N1536 r2036S1536N1172
theorem r2036 : (∑ j : Row, |coeff 2036 j|) ≤ 8/10^11 :=
  close_row 2036 (p:=r2036Packed) (d:=r2036Den) (b:=302) r2036Bits r2036Scale (by decide) r2036S0N2708
#print axioms r2036
end HopfSpec.MixedReport.FrozenRows.RowBatch
