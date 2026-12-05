import Round2uBatch1726P0
import Round2uBatch1726P1
import Round2uBatch1726P2
import Round2uBatch1726P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1726S0N1536 : Budget r1726Packed 1726 r1726Den 0 1536 96 := @join r1726Packed 1726 r1726Den 0 768 768 48 48 r1726Part0 r1726Part1
private theorem r1726S1536N1172 : Budget r1726Packed 1726 r1726Den 1536 1172 1690 := @join r1726Packed 1726 r1726Den 1536 768 404 1665 25 r1726Part2 r1726Part3
private theorem r1726S0N2708 : Budget r1726Packed 1726 r1726Den 0 2708 1786 := @join r1726Packed 1726 r1726Den 0 1536 1172 96 1690 r1726S0N1536 r1726S1536N1172
theorem r1726 : (∑ j : Row, |coeff 1726 j|) ≤ 8/10^11 :=
  close_row 1726 (p:=r1726Packed) (d:=r1726Den) (b:=1786) r1726Bits r1726Scale (by decide) r1726S0N2708
#print axioms r1726
end HopfSpec.MixedReport.FrozenRows.RowBatch
