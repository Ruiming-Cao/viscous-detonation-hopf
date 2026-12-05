import Round2uBatch1494P0
import Round2uBatch1494P1
import Round2uBatch1494P2
import Round2uBatch1494P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1494S0N1536 : Budget r1494Packed 1494 r1494Den 0 1536 251 := @join r1494Packed 1494 r1494Den 0 768 768 48 203 r1494Part0 r1494Part1
private theorem r1494S1536N1172 : Budget r1494Packed 1494 r1494Den 1536 1172 2415 := @join r1494Packed 1494 r1494Den 1536 768 404 2390 25 r1494Part2 r1494Part3
private theorem r1494S0N2708 : Budget r1494Packed 1494 r1494Den 0 2708 2666 := @join r1494Packed 1494 r1494Den 0 1536 1172 251 2415 r1494S0N1536 r1494S1536N1172
theorem r1494 : (∑ j : Row, |coeff 1494 j|) ≤ 8/10^11 :=
  close_row 1494 (p:=r1494Packed) (d:=r1494Den) (b:=2666) r1494Bits r1494Scale (by decide) r1494S0N2708
#print axioms r1494
end HopfSpec.MixedReport.FrozenRows.RowBatch
