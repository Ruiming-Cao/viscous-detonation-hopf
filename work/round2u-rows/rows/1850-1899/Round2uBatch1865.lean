import Round2uBatch1865P0
import Round2uBatch1865P1
import Round2uBatch1865P2
import Round2uBatch1865P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1865S0N1536 : Budget r1865Packed 1865 r1865Den 0 1536 96 := @join r1865Packed 1865 r1865Den 0 768 768 48 48 r1865Part0 r1865Part1
private theorem r1865S1536N1172 : Budget r1865Packed 1865 r1865Den 1536 1172 708 := @join r1865Packed 1865 r1865Den 1536 768 404 683 25 r1865Part2 r1865Part3
private theorem r1865S0N2708 : Budget r1865Packed 1865 r1865Den 0 2708 804 := @join r1865Packed 1865 r1865Den 0 1536 1172 96 708 r1865S0N1536 r1865S1536N1172
theorem r1865 : (∑ j : Row, |coeff 1865 j|) ≤ 8/10^11 :=
  close_row 1865 (p:=r1865Packed) (d:=r1865Den) (b:=804) r1865Bits r1865Scale (by decide) r1865S0N2708
#print axioms r1865
end HopfSpec.MixedReport.FrozenRows.RowBatch
