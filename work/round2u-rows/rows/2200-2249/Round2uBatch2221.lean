import Round2uBatch2221P0
import Round2uBatch2221P1
import Round2uBatch2221P2
import Round2uBatch2221P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2221S0N1536 : Budget r2221Packed 2221 r2221Den 0 1536 96 := @join r2221Packed 2221 r2221Den 0 768 768 48 48 r2221Part0 r2221Part1
private theorem r2221S1536N1172 : Budget r2221Packed 2221 r2221Den 1536 1172 164 := @join r2221Packed 2221 r2221Den 1536 768 404 132 32 r2221Part2 r2221Part3
private theorem r2221S0N2708 : Budget r2221Packed 2221 r2221Den 0 2708 260 := @join r2221Packed 2221 r2221Den 0 1536 1172 96 164 r2221S0N1536 r2221S1536N1172
theorem r2221 : (∑ j : Row, |coeff 2221 j|) ≤ 8/10^11 :=
  close_row 2221 (p:=r2221Packed) (d:=r2221Den) (b:=260) r2221Bits r2221Scale (by decide) r2221S0N2708
#print axioms r2221
end HopfSpec.MixedReport.FrozenRows.RowBatch
