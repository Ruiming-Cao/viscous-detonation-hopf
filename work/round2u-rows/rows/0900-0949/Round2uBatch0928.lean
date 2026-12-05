import Round2uBatch0928P0
import Round2uBatch0928P1
import Round2uBatch0928P2
import Round2uBatch0928P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0928S0N1536 : Budget r0928Packed 928 r0928Den 0 1536 513 := @join r0928Packed 928 r0928Den 0 768 768 48 465 r0928Part0 r0928Part1
private theorem r0928S1536N1172 : Budget r0928Packed 928 r0928Den 1536 1172 597 := @join r0928Packed 928 r0928Den 1536 768 404 572 25 r0928Part2 r0928Part3
private theorem r0928S0N2708 : Budget r0928Packed 928 r0928Den 0 2708 1110 := @join r0928Packed 928 r0928Den 0 1536 1172 513 597 r0928S0N1536 r0928S1536N1172
theorem r0928 : (∑ j : Row, |coeff 928 j|) ≤ 8/10^11 :=
  close_row 928 (p:=r0928Packed) (d:=r0928Den) (b:=1110) r0928Bits r0928Scale (by decide) r0928S0N2708
#print axioms r0928
end HopfSpec.MixedReport.FrozenRows.RowBatch
