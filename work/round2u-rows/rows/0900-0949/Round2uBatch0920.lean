import Round2uBatch0920P0
import Round2uBatch0920P1
import Round2uBatch0920P2
import Round2uBatch0920P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0920S0N1536 : Budget r0920Packed 920 r0920Den 0 1536 533 := @join r0920Packed 920 r0920Den 0 768 768 48 485 r0920Part0 r0920Part1
private theorem r0920S1536N1172 : Budget r0920Packed 920 r0920Den 1536 1172 630 := @join r0920Packed 920 r0920Den 1536 768 404 605 25 r0920Part2 r0920Part3
private theorem r0920S0N2708 : Budget r0920Packed 920 r0920Den 0 2708 1163 := @join r0920Packed 920 r0920Den 0 1536 1172 533 630 r0920S0N1536 r0920S1536N1172
theorem r0920 : (∑ j : Row, |coeff 920 j|) ≤ 8/10^11 :=
  close_row 920 (p:=r0920Packed) (d:=r0920Den) (b:=1163) r0920Bits r0920Scale (by decide) r0920S0N2708
#print axioms r0920
end HopfSpec.MixedReport.FrozenRows.RowBatch
