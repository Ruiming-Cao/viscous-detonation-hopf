import Round2uBatch0793P0
import Round2uBatch0793P1
import Round2uBatch0793P2
import Round2uBatch0793P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0793S0N1536 : Budget r0793Packed 793 r0793Den 0 1536 1380 := @join r0793Packed 793 r0793Den 0 768 768 48 1332 r0793Part0 r0793Part1
private theorem r0793S1536N1172 : Budget r0793Packed 793 r0793Den 1536 1172 1410 := @join r0793Packed 793 r0793Den 1536 768 404 1384 26 r0793Part2 r0793Part3
private theorem r0793S0N2708 : Budget r0793Packed 793 r0793Den 0 2708 2790 := @join r0793Packed 793 r0793Den 0 1536 1172 1380 1410 r0793S0N1536 r0793S1536N1172
theorem r0793 : (∑ j : Row, |coeff 793 j|) ≤ 8/10^11 :=
  close_row 793 (p:=r0793Packed) (d:=r0793Den) (b:=2790) r0793Bits r0793Scale (by decide) r0793S0N2708
#print axioms r0793
end HopfSpec.MixedReport.FrozenRows.RowBatch
