import Round2uBatch2615P0
import Round2uBatch2615P1
import Round2uBatch2615P2
import Round2uBatch2615P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2615S0N1536 : Budget r2615Packed 2615 r2615Den 0 1536 96 := @join r2615Packed 2615 r2615Den 0 768 768 48 48 r2615Part0 r2615Part1
private theorem r2615S1536N1172 : Budget r2615Packed 2615 r2615Den 1536 1172 816 := @join r2615Packed 2615 r2615Den 1536 768 404 48 768 r2615Part2 r2615Part3
private theorem r2615S0N2708 : Budget r2615Packed 2615 r2615Den 0 2708 912 := @join r2615Packed 2615 r2615Den 0 1536 1172 96 816 r2615S0N1536 r2615S1536N1172
theorem r2615 : (∑ j : Row, |coeff 2615 j|) ≤ 8/10^11 :=
  close_row 2615 (p:=r2615Packed) (d:=r2615Den) (b:=912) r2615Bits r2615Scale (by decide) r2615S0N2708
#print axioms r2615
end HopfSpec.MixedReport.FrozenRows.RowBatch
