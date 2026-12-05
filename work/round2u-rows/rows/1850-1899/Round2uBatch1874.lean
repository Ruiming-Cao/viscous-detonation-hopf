import Round2uBatch1874P0
import Round2uBatch1874P1
import Round2uBatch1874P2
import Round2uBatch1874P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1874S0N1536 : Budget r1874Packed 1874 r1874Den 0 1536 96 := @join r1874Packed 1874 r1874Den 0 768 768 48 48 r1874Part0 r1874Part1
private theorem r1874S1536N1172 : Budget r1874Packed 1874 r1874Den 1536 1172 1279 := @join r1874Packed 1874 r1874Den 1536 768 404 1254 25 r1874Part2 r1874Part3
private theorem r1874S0N2708 : Budget r1874Packed 1874 r1874Den 0 2708 1375 := @join r1874Packed 1874 r1874Den 0 1536 1172 96 1279 r1874S0N1536 r1874S1536N1172
theorem r1874 : (∑ j : Row, |coeff 1874 j|) ≤ 8/10^11 :=
  close_row 1874 (p:=r1874Packed) (d:=r1874Den) (b:=1375) r1874Bits r1874Scale (by decide) r1874S0N2708
#print axioms r1874
end HopfSpec.MixedReport.FrozenRows.RowBatch
