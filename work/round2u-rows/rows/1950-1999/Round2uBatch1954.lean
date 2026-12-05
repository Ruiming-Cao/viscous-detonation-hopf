import Round2uBatch1954P0
import Round2uBatch1954P1
import Round2uBatch1954P2
import Round2uBatch1954P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1954S0N1536 : Budget r1954Packed 1954 r1954Den 0 1536 96 := @join r1954Packed 1954 r1954Den 0 768 768 48 48 r1954Part0 r1954Part1
private theorem r1954S1536N1172 : Budget r1954Packed 1954 r1954Den 1536 1172 902 := @join r1954Packed 1954 r1954Den 1536 768 404 876 26 r1954Part2 r1954Part3
private theorem r1954S0N2708 : Budget r1954Packed 1954 r1954Den 0 2708 998 := @join r1954Packed 1954 r1954Den 0 1536 1172 96 902 r1954S0N1536 r1954S1536N1172
theorem r1954 : (∑ j : Row, |coeff 1954 j|) ≤ 8/10^11 :=
  close_row 1954 (p:=r1954Packed) (d:=r1954Den) (b:=998) r1954Bits r1954Scale (by decide) r1954S0N2708
#print axioms r1954
end HopfSpec.MixedReport.FrozenRows.RowBatch
