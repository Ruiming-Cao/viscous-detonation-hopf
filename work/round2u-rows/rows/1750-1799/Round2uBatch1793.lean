import Round2uBatch1793P0
import Round2uBatch1793P1
import Round2uBatch1793P2
import Round2uBatch1793P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1793S0N1536 : Budget r1793Packed 1793 r1793Den 0 1536 96 := @join r1793Packed 1793 r1793Den 0 768 768 48 48 r1793Part0 r1793Part1
private theorem r1793S1536N1172 : Budget r1793Packed 1793 r1793Den 1536 1172 923 := @join r1793Packed 1793 r1793Den 1536 768 404 898 25 r1793Part2 r1793Part3
private theorem r1793S0N2708 : Budget r1793Packed 1793 r1793Den 0 2708 1019 := @join r1793Packed 1793 r1793Den 0 1536 1172 96 923 r1793S0N1536 r1793S1536N1172
theorem r1793 : (∑ j : Row, |coeff 1793 j|) ≤ 8/10^11 :=
  close_row 1793 (p:=r1793Packed) (d:=r1793Den) (b:=1019) r1793Bits r1793Scale (by decide) r1793S0N2708
#print axioms r1793
end HopfSpec.MixedReport.FrozenRows.RowBatch
