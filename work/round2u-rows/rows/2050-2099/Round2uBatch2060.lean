import Round2uBatch2060P0
import Round2uBatch2060P1
import Round2uBatch2060P2
import Round2uBatch2060P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2060S0N1536 : Budget r2060Packed 2060 r2060Den 0 1536 96 := @join r2060Packed 2060 r2060Den 0 768 768 48 48 r2060Part0 r2060Part1
private theorem r2060S1536N1172 : Budget r2060Packed 2060 r2060Den 1536 1172 189 := @join r2060Packed 2060 r2060Den 1536 768 404 164 25 r2060Part2 r2060Part3
private theorem r2060S0N2708 : Budget r2060Packed 2060 r2060Den 0 2708 285 := @join r2060Packed 2060 r2060Den 0 1536 1172 96 189 r2060S0N1536 r2060S1536N1172
theorem r2060 : (∑ j : Row, |coeff 2060 j|) ≤ 8/10^11 :=
  close_row 2060 (p:=r2060Packed) (d:=r2060Den) (b:=285) r2060Bits r2060Scale (by decide) r2060S0N2708
#print axioms r2060
end HopfSpec.MixedReport.FrozenRows.RowBatch
