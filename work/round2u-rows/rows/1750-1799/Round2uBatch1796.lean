import Round2uBatch1796P0
import Round2uBatch1796P1
import Round2uBatch1796P2
import Round2uBatch1796P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1796S0N1536 : Budget r1796Packed 1796 r1796Den 0 1536 96 := @join r1796Packed 1796 r1796Den 0 768 768 48 48 r1796Part0 r1796Part1
private theorem r1796S1536N1172 : Budget r1796Packed 1796 r1796Den 1536 1172 405 := @join r1796Packed 1796 r1796Den 1536 768 404 380 25 r1796Part2 r1796Part3
private theorem r1796S0N2708 : Budget r1796Packed 1796 r1796Den 0 2708 501 := @join r1796Packed 1796 r1796Den 0 1536 1172 96 405 r1796S0N1536 r1796S1536N1172
theorem r1796 : (∑ j : Row, |coeff 1796 j|) ≤ 8/10^11 :=
  close_row 1796 (p:=r1796Packed) (d:=r1796Den) (b:=501) r1796Bits r1796Scale (by decide) r1796S0N2708
#print axioms r1796
end HopfSpec.MixedReport.FrozenRows.RowBatch
