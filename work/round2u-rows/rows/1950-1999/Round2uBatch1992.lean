import Round2uBatch1992P0
import Round2uBatch1992P1
import Round2uBatch1992P2
import Round2uBatch1992P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1992S0N1536 : Budget r1992Packed 1992 r1992Den 0 1536 96 := @join r1992Packed 1992 r1992Den 0 768 768 48 48 r1992Part0 r1992Part1
private theorem r1992S1536N1172 : Budget r1992Packed 1992 r1992Den 1536 1172 217 := @join r1992Packed 1992 r1992Den 1536 768 404 192 25 r1992Part2 r1992Part3
private theorem r1992S0N2708 : Budget r1992Packed 1992 r1992Den 0 2708 313 := @join r1992Packed 1992 r1992Den 0 1536 1172 96 217 r1992S0N1536 r1992S1536N1172
theorem r1992 : (∑ j : Row, |coeff 1992 j|) ≤ 8/10^11 :=
  close_row 1992 (p:=r1992Packed) (d:=r1992Den) (b:=313) r1992Bits r1992Scale (by decide) r1992S0N2708
#print axioms r1992
end HopfSpec.MixedReport.FrozenRows.RowBatch
