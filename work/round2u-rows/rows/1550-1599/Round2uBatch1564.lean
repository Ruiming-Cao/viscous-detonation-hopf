import Round2uBatch1564P0
import Round2uBatch1564P1
import Round2uBatch1564P2
import Round2uBatch1564P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1564S0N1536 : Budget r1564Packed 1564 r1564Den 0 1536 96 := @join r1564Packed 1564 r1564Den 0 768 768 48 48 r1564Part0 r1564Part1
private theorem r1564S1536N1172 : Budget r1564Packed 1564 r1564Den 1536 1172 568 := @join r1564Packed 1564 r1564Den 1536 768 404 543 25 r1564Part2 r1564Part3
private theorem r1564S0N2708 : Budget r1564Packed 1564 r1564Den 0 2708 664 := @join r1564Packed 1564 r1564Den 0 1536 1172 96 568 r1564S0N1536 r1564S1536N1172
theorem r1564 : (∑ j : Row, |coeff 1564 j|) ≤ 8/10^11 :=
  close_row 1564 (p:=r1564Packed) (d:=r1564Den) (b:=664) r1564Bits r1564Scale (by decide) r1564S0N2708
#print axioms r1564
end HopfSpec.MixedReport.FrozenRows.RowBatch
