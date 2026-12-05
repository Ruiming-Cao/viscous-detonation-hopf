import Round2uBatch1974P0
import Round2uBatch1974P1
import Round2uBatch1974P2
import Round2uBatch1974P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1974S0N1536 : Budget r1974Packed 1974 r1974Den 0 1536 96 := @join r1974Packed 1974 r1974Den 0 768 768 48 48 r1974Part0 r1974Part1
private theorem r1974S1536N1172 : Budget r1974Packed 1974 r1974Den 1536 1172 879 := @join r1974Packed 1974 r1974Den 1536 768 404 852 27 r1974Part2 r1974Part3
private theorem r1974S0N2708 : Budget r1974Packed 1974 r1974Den 0 2708 975 := @join r1974Packed 1974 r1974Den 0 1536 1172 96 879 r1974S0N1536 r1974S1536N1172
theorem r1974 : (∑ j : Row, |coeff 1974 j|) ≤ 8/10^11 :=
  close_row 1974 (p:=r1974Packed) (d:=r1974Den) (b:=975) r1974Bits r1974Scale (by decide) r1974S0N2708
#print axioms r1974
end HopfSpec.MixedReport.FrozenRows.RowBatch
