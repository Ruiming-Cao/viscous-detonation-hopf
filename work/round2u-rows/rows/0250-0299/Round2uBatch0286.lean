import Round2uBatch0286P0
import Round2uBatch0286P1
import Round2uBatch0286P2
import Round2uBatch0286P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0286S0N1536 : Budget r0286Packed 286 r0286Den 0 1536 3739 := @join r0286Packed 286 r0286Den 0 768 768 1491 2248 r0286Part0 r0286Part1
private theorem r0286S1536N1172 : Budget r0286Packed 286 r0286Den 1536 1172 2475 := @join r0286Packed 286 r0286Den 1536 768 404 2450 25 r0286Part2 r0286Part3
private theorem r0286S0N2708 : Budget r0286Packed 286 r0286Den 0 2708 6214 := @join r0286Packed 286 r0286Den 0 1536 1172 3739 2475 r0286S0N1536 r0286S1536N1172
theorem r0286 : (∑ j : Row, |coeff 286 j|) ≤ 8/10^11 :=
  close_row 286 (p:=r0286Packed) (d:=r0286Den) (b:=6214) r0286Bits r0286Scale (by decide) r0286S0N2708
#print axioms r0286
end HopfSpec.MixedReport.FrozenRows.RowBatch
