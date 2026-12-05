import Round2uBatch0758P0
import Round2uBatch0758P1
import Round2uBatch0758P2
import Round2uBatch0758P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0758S0N1536 : Budget r0758Packed 758 r0758Den 0 1536 2332 := @join r0758Packed 758 r0758Den 0 768 768 138 2194 r0758Part0 r0758Part1
private theorem r0758S1536N1172 : Budget r0758Packed 758 r0758Den 1536 1172 2434 := @join r0758Packed 758 r0758Den 1536 768 404 2409 25 r0758Part2 r0758Part3
private theorem r0758S0N2708 : Budget r0758Packed 758 r0758Den 0 2708 4766 := @join r0758Packed 758 r0758Den 0 1536 1172 2332 2434 r0758S0N1536 r0758S1536N1172
theorem r0758 : (∑ j : Row, |coeff 758 j|) ≤ 8/10^11 :=
  close_row 758 (p:=r0758Packed) (d:=r0758Den) (b:=4766) r0758Bits r0758Scale (by decide) r0758S0N2708
#print axioms r0758
end HopfSpec.MixedReport.FrozenRows.RowBatch
