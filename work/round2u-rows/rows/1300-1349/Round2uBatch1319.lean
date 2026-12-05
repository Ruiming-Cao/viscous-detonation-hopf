import Round2uBatch1319P0
import Round2uBatch1319P1
import Round2uBatch1319P2
import Round2uBatch1319P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1319S0N1536 : Budget r1319Packed 1319 r1319Den 0 1536 338 := @join r1319Packed 1319 r1319Den 0 768 768 48 290 r1319Part0 r1319Part1
private theorem r1319S1536N1172 : Budget r1319Packed 1319 r1319Den 1536 1172 780 := @join r1319Packed 1319 r1319Den 1536 768 404 755 25 r1319Part2 r1319Part3
private theorem r1319S0N2708 : Budget r1319Packed 1319 r1319Den 0 2708 1118 := @join r1319Packed 1319 r1319Den 0 1536 1172 338 780 r1319S0N1536 r1319S1536N1172
theorem r1319 : (∑ j : Row, |coeff 1319 j|) ≤ 8/10^11 :=
  close_row 1319 (p:=r1319Packed) (d:=r1319Den) (b:=1118) r1319Bits r1319Scale (by decide) r1319S0N2708
#print axioms r1319
end HopfSpec.MixedReport.FrozenRows.RowBatch
