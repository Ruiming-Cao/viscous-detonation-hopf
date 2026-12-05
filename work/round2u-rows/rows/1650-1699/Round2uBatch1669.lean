import Round2uBatch1669P0
import Round2uBatch1669P1
import Round2uBatch1669P2
import Round2uBatch1669P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1669S0N1536 : Budget r1669Packed 1669 r1669Den 0 1536 96 := @join r1669Packed 1669 r1669Den 0 768 768 48 48 r1669Part0 r1669Part1
private theorem r1669S1536N1172 : Budget r1669Packed 1669 r1669Den 1536 1172 1155 := @join r1669Packed 1669 r1669Den 1536 768 404 1130 25 r1669Part2 r1669Part3
private theorem r1669S0N2708 : Budget r1669Packed 1669 r1669Den 0 2708 1251 := @join r1669Packed 1669 r1669Den 0 1536 1172 96 1155 r1669S0N1536 r1669S1536N1172
theorem r1669 : (∑ j : Row, |coeff 1669 j|) ≤ 8/10^11 :=
  close_row 1669 (p:=r1669Packed) (d:=r1669Den) (b:=1251) r1669Bits r1669Scale (by decide) r1669S0N2708
#print axioms r1669
end HopfSpec.MixedReport.FrozenRows.RowBatch
