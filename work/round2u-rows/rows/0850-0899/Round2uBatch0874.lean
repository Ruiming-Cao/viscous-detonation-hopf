import Round2uBatch0874P0
import Round2uBatch0874P1
import Round2uBatch0874P2
import Round2uBatch0874P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0874S0N1536 : Budget r0874Packed 874 r0874Den 0 1536 2016 := @join r0874Packed 874 r0874Den 0 768 768 48 1968 r0874Part0 r0874Part1
private theorem r0874S1536N1172 : Budget r0874Packed 874 r0874Den 1536 1172 2344 := @join r0874Packed 874 r0874Den 1536 768 404 2318 26 r0874Part2 r0874Part3
private theorem r0874S0N2708 : Budget r0874Packed 874 r0874Den 0 2708 4360 := @join r0874Packed 874 r0874Den 0 1536 1172 2016 2344 r0874S0N1536 r0874S1536N1172
theorem r0874 : (∑ j : Row, |coeff 874 j|) ≤ 8/10^11 :=
  close_row 874 (p:=r0874Packed) (d:=r0874Den) (b:=4360) r0874Bits r0874Scale (by decide) r0874S0N2708
#print axioms r0874
end HopfSpec.MixedReport.FrozenRows.RowBatch
