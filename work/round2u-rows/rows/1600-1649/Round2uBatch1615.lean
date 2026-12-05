import Round2uBatch1615P0
import Round2uBatch1615P1
import Round2uBatch1615P2
import Round2uBatch1615P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1615S0N1536 : Budget r1615Packed 1615 r1615Den 0 1536 96 := @join r1615Packed 1615 r1615Den 0 768 768 48 48 r1615Part0 r1615Part1
private theorem r1615S1536N1172 : Budget r1615Packed 1615 r1615Den 1536 1172 730 := @join r1615Packed 1615 r1615Den 1536 768 404 705 25 r1615Part2 r1615Part3
private theorem r1615S0N2708 : Budget r1615Packed 1615 r1615Den 0 2708 826 := @join r1615Packed 1615 r1615Den 0 1536 1172 96 730 r1615S0N1536 r1615S1536N1172
theorem r1615 : (∑ j : Row, |coeff 1615 j|) ≤ 8/10^11 :=
  close_row 1615 (p:=r1615Packed) (d:=r1615Den) (b:=826) r1615Bits r1615Scale (by decide) r1615S0N2708
#print axioms r1615
end HopfSpec.MixedReport.FrozenRows.RowBatch
