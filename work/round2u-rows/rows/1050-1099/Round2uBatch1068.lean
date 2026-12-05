import Round2uBatch1068P0
import Round2uBatch1068P1
import Round2uBatch1068P2
import Round2uBatch1068P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1068S0N1536 : Budget r1068Packed 1068 r1068Den 0 1536 456 := @join r1068Packed 1068 r1068Den 0 768 768 48 408 r1068Part0 r1068Part1
private theorem r1068S1536N1172 : Budget r1068Packed 1068 r1068Den 1536 1172 599 := @join r1068Packed 1068 r1068Den 1536 768 404 574 25 r1068Part2 r1068Part3
private theorem r1068S0N2708 : Budget r1068Packed 1068 r1068Den 0 2708 1055 := @join r1068Packed 1068 r1068Den 0 1536 1172 456 599 r1068S0N1536 r1068S1536N1172
theorem r1068 : (∑ j : Row, |coeff 1068 j|) ≤ 8/10^11 :=
  close_row 1068 (p:=r1068Packed) (d:=r1068Den) (b:=1055) r1068Bits r1068Scale (by decide) r1068S0N2708
#print axioms r1068
end HopfSpec.MixedReport.FrozenRows.RowBatch
