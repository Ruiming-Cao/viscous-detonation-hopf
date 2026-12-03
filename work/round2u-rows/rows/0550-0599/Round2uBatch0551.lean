import Round2uBatch0551P0
import Round2uBatch0551P1
import Round2uBatch0551P2
import Round2uBatch0551P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0551S0N1536 : Budget r0551Packed 551 r0551Den 0 1536 1045 := @join r0551Packed 551 r0551Den 0 768 768 284 761 r0551Part0 r0551Part1
private theorem r0551S1536N1172 : Budget r0551Packed 551 r0551Den 1536 1172 745 := @join r0551Packed 551 r0551Den 1536 768 404 720 25 r0551Part2 r0551Part3
private theorem r0551S0N2708 : Budget r0551Packed 551 r0551Den 0 2708 1790 := @join r0551Packed 551 r0551Den 0 1536 1172 1045 745 r0551S0N1536 r0551S1536N1172
theorem r0551 : (∑ j : Row, |coeff 551 j|) ≤ 8/10^11 :=
  close_row 551 (p:=r0551Packed) (d:=r0551Den) (b:=1790) r0551Bits r0551Scale (by decide) r0551S0N2708
#print axioms r0551
end HopfSpec.MixedReport.FrozenRows.RowBatch
