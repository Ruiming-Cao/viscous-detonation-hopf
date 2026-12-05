import Round2uBatch1881P0
import Round2uBatch1881P1
import Round2uBatch1881P2
import Round2uBatch1881P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1881S0N1536 : Budget r1881Packed 1881 r1881Den 0 1536 96 := @join r1881Packed 1881 r1881Den 0 768 768 48 48 r1881Part0 r1881Part1
private theorem r1881S1536N1172 : Budget r1881Packed 1881 r1881Den 1536 1172 697 := @join r1881Packed 1881 r1881Den 1536 768 404 672 25 r1881Part2 r1881Part3
private theorem r1881S0N2708 : Budget r1881Packed 1881 r1881Den 0 2708 793 := @join r1881Packed 1881 r1881Den 0 1536 1172 96 697 r1881S0N1536 r1881S1536N1172
theorem r1881 : (∑ j : Row, |coeff 1881 j|) ≤ 8/10^11 :=
  close_row 1881 (p:=r1881Packed) (d:=r1881Den) (b:=793) r1881Bits r1881Scale (by decide) r1881S0N2708
#print axioms r1881
end HopfSpec.MixedReport.FrozenRows.RowBatch
