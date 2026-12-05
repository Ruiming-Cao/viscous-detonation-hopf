import Round2uBatch1285P0
import Round2uBatch1285P1
import Round2uBatch1285P2
import Round2uBatch1285P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1285S0N1536 : Budget r1285Packed 1285 r1285Den 0 1536 619 := @join r1285Packed 1285 r1285Den 0 768 768 48 571 r1285Part0 r1285Part1
private theorem r1285S1536N1172 : Budget r1285Packed 1285 r1285Den 1536 1172 1516 := @join r1285Packed 1285 r1285Den 1536 768 404 1491 25 r1285Part2 r1285Part3
private theorem r1285S0N2708 : Budget r1285Packed 1285 r1285Den 0 2708 2135 := @join r1285Packed 1285 r1285Den 0 1536 1172 619 1516 r1285S0N1536 r1285S1536N1172
theorem r1285 : (∑ j : Row, |coeff 1285 j|) ≤ 8/10^11 :=
  close_row 1285 (p:=r1285Packed) (d:=r1285Den) (b:=2135) r1285Bits r1285Scale (by decide) r1285S0N2708
#print axioms r1285
end HopfSpec.MixedReport.FrozenRows.RowBatch
