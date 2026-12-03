import Round2uBatch0285P0
import Round2uBatch0285P1
import Round2uBatch0285P2
import Round2uBatch0285P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0285S0N1536 : Budget r0285Packed 285 r0285Den 0 1536 2126 := @join r0285Packed 285 r0285Den 0 768 768 832 1294 r0285Part0 r0285Part1
private theorem r0285S1536N1172 : Budget r0285Packed 285 r0285Den 1536 1172 1324 := @join r0285Packed 285 r0285Den 1536 768 404 1299 25 r0285Part2 r0285Part3
private theorem r0285S0N2708 : Budget r0285Packed 285 r0285Den 0 2708 3450 := @join r0285Packed 285 r0285Den 0 1536 1172 2126 1324 r0285S0N1536 r0285S1536N1172
theorem r0285 : (∑ j : Row, |coeff 285 j|) ≤ 8/10^11 :=
  close_row 285 (p:=r0285Packed) (d:=r0285Den) (b:=3450) r0285Bits r0285Scale (by decide) r0285S0N2708
#print axioms r0285
end HopfSpec.MixedReport.FrozenRows.RowBatch
