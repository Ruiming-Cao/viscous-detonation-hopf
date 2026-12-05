import Round2uBatch1714P0
import Round2uBatch1714P1
import Round2uBatch1714P2
import Round2uBatch1714P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1714S0N1536 : Budget r1714Packed 1714 r1714Den 0 1536 96 := @join r1714Packed 1714 r1714Den 0 768 768 48 48 r1714Part0 r1714Part1
private theorem r1714S1536N1172 : Budget r1714Packed 1714 r1714Den 1536 1172 1871 := @join r1714Packed 1714 r1714Den 1536 768 404 1844 27 r1714Part2 r1714Part3
private theorem r1714S0N2708 : Budget r1714Packed 1714 r1714Den 0 2708 1967 := @join r1714Packed 1714 r1714Den 0 1536 1172 96 1871 r1714S0N1536 r1714S1536N1172
theorem r1714 : (∑ j : Row, |coeff 1714 j|) ≤ 8/10^11 :=
  close_row 1714 (p:=r1714Packed) (d:=r1714Den) (b:=1967) r1714Bits r1714Scale (by decide) r1714S0N2708
#print axioms r1714
end HopfSpec.MixedReport.FrozenRows.RowBatch
