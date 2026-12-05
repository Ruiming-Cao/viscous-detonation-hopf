import Round2uBatch2612P0
import Round2uBatch2612P1
import Round2uBatch2612P2
import Round2uBatch2612P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2612S0N1536 : Budget r2612Packed 2612 r2612Den 0 1536 96 := @join r2612Packed 2612 r2612Den 0 768 768 48 48 r2612Part0 r2612Part1
private theorem r2612S1536N1172 : Budget r2612Packed 2612 r2612Den 1536 1172 520 := @join r2612Packed 2612 r2612Den 1536 768 404 48 472 r2612Part2 r2612Part3
private theorem r2612S0N2708 : Budget r2612Packed 2612 r2612Den 0 2708 616 := @join r2612Packed 2612 r2612Den 0 1536 1172 96 520 r2612S0N1536 r2612S1536N1172
theorem r2612 : (∑ j : Row, |coeff 2612 j|) ≤ 8/10^11 :=
  close_row 2612 (p:=r2612Packed) (d:=r2612Den) (b:=616) r2612Bits r2612Scale (by decide) r2612S0N2708
#print axioms r2612
end HopfSpec.MixedReport.FrozenRows.RowBatch
