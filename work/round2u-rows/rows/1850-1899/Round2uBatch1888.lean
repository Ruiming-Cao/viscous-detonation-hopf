import Round2uBatch1888P0
import Round2uBatch1888P1
import Round2uBatch1888P2
import Round2uBatch1888P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1888S0N1536 : Budget r1888Packed 1888 r1888Den 0 1536 96 := @join r1888Packed 1888 r1888Den 0 768 768 48 48 r1888Part0 r1888Part1
private theorem r1888S1536N1172 : Budget r1888Packed 1888 r1888Den 1536 1172 330 := @join r1888Packed 1888 r1888Den 1536 768 404 305 25 r1888Part2 r1888Part3
private theorem r1888S0N2708 : Budget r1888Packed 1888 r1888Den 0 2708 426 := @join r1888Packed 1888 r1888Den 0 1536 1172 96 330 r1888S0N1536 r1888S1536N1172
theorem r1888 : (∑ j : Row, |coeff 1888 j|) ≤ 8/10^11 :=
  close_row 1888 (p:=r1888Packed) (d:=r1888Den) (b:=426) r1888Bits r1888Scale (by decide) r1888S0N2708
#print axioms r1888
end HopfSpec.MixedReport.FrozenRows.RowBatch
