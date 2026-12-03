import Round2uBatch0669P0
import Round2uBatch0669P1
import Round2uBatch0669P2
import Round2uBatch0669P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0669S0N1536 : Budget r0669Packed 669 r0669Den 0 1536 1568 := @join r0669Packed 669 r0669Den 0 768 768 227 1341 r0669Part0 r0669Part1
private theorem r0669S1536N1172 : Budget r0669Packed 669 r0669Den 1536 1172 1398 := @join r0669Packed 669 r0669Den 1536 768 404 1373 25 r0669Part2 r0669Part3
private theorem r0669S0N2708 : Budget r0669Packed 669 r0669Den 0 2708 2966 := @join r0669Packed 669 r0669Den 0 1536 1172 1568 1398 r0669S0N1536 r0669S1536N1172
theorem r0669 : (∑ j : Row, |coeff 669 j|) ≤ 8/10^11 :=
  close_row 669 (p:=r0669Packed) (d:=r0669Den) (b:=2966) r0669Bits r0669Scale (by decide) r0669S0N2708
#print axioms r0669
end HopfSpec.MixedReport.FrozenRows.RowBatch
