import Round2uBatch0177P0
import Round2uBatch0177P1
import Round2uBatch0177P2
import Round2uBatch0177P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0177S0N1536 : Budget r0177Packed 177 r0177Den 0 1536 2292 := @join r0177Packed 177 r0177Den 0 768 768 1001 1291 r0177Part0 r0177Part1
private theorem r0177S1536N1172 : Budget r0177Packed 177 r0177Den 1536 1172 1440 := @join r0177Packed 177 r0177Den 1536 768 404 1415 25 r0177Part2 r0177Part3
private theorem r0177S0N2708 : Budget r0177Packed 177 r0177Den 0 2708 3732 := @join r0177Packed 177 r0177Den 0 1536 1172 2292 1440 r0177S0N1536 r0177S1536N1172
theorem r0177 : (∑ j : Row, |coeff 177 j|) ≤ 8/10^11 :=
  close_row 177 (p:=r0177Packed) (d:=r0177Den) (b:=3732) r0177Bits r0177Scale (by decide) r0177S0N2708
#print axioms r0177
end HopfSpec.MixedReport.FrozenRows.RowBatch
