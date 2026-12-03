import Round2uBatch0704P0
import Round2uBatch0704P1
import Round2uBatch0704P2
import Round2uBatch0704P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0704S0N1536 : Budget r0704Packed 704 r0704Den 0 1536 683 := @join r0704Packed 704 r0704Den 0 768 768 95 588 r0704Part0 r0704Part1
private theorem r0704S1536N1172 : Budget r0704Packed 704 r0704Den 1536 1172 604 := @join r0704Packed 704 r0704Den 1536 768 404 579 25 r0704Part2 r0704Part3
private theorem r0704S0N2708 : Budget r0704Packed 704 r0704Den 0 2708 1287 := @join r0704Packed 704 r0704Den 0 1536 1172 683 604 r0704S0N1536 r0704S1536N1172
theorem r0704 : (∑ j : Row, |coeff 704 j|) ≤ 8/10^11 :=
  close_row 704 (p:=r0704Packed) (d:=r0704Den) (b:=1287) r0704Bits r0704Scale (by decide) r0704S0N2708
#print axioms r0704
end HopfSpec.MixedReport.FrozenRows.RowBatch
