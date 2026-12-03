import Round2uBatch0221P0
import Round2uBatch0221P1
import Round2uBatch0221P2
import Round2uBatch0221P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0221S0N1536 : Budget r0221Packed 221 r0221Den 0 1536 2235 := @join r0221Packed 221 r0221Den 0 768 768 929 1306 r0221Part0 r0221Part1
private theorem r0221S1536N1172 : Budget r0221Packed 221 r0221Den 1536 1172 1342 := @join r0221Packed 221 r0221Den 1536 768 404 1317 25 r0221Part2 r0221Part3
private theorem r0221S0N2708 : Budget r0221Packed 221 r0221Den 0 2708 3577 := @join r0221Packed 221 r0221Den 0 1536 1172 2235 1342 r0221S0N1536 r0221S1536N1172
theorem r0221 : (∑ j : Row, |coeff 221 j|) ≤ 8/10^11 :=
  close_row 221 (p:=r0221Packed) (d:=r0221Den) (b:=3577) r0221Bits r0221Scale (by decide) r0221S0N2708
#print axioms r0221
end HopfSpec.MixedReport.FrozenRows.RowBatch
