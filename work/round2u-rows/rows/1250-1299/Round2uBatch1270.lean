import Round2uBatch1270P0
import Round2uBatch1270P1
import Round2uBatch1270P2
import Round2uBatch1270P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1270S0N1536 : Budget r1270Packed 1270 r1270Den 0 1536 1012 := @join r1270Packed 1270 r1270Den 0 768 768 48 964 r1270Part0 r1270Part1
private theorem r1270S1536N1172 : Budget r1270Packed 1270 r1270Den 1536 1172 2299 := @join r1270Packed 1270 r1270Den 1536 768 404 2273 26 r1270Part2 r1270Part3
private theorem r1270S0N2708 : Budget r1270Packed 1270 r1270Den 0 2708 3311 := @join r1270Packed 1270 r1270Den 0 1536 1172 1012 2299 r1270S0N1536 r1270S1536N1172
theorem r1270 : (∑ j : Row, |coeff 1270 j|) ≤ 8/10^11 :=
  close_row 1270 (p:=r1270Packed) (d:=r1270Den) (b:=3311) r1270Bits r1270Scale (by decide) r1270S0N2708
#print axioms r1270
end HopfSpec.MixedReport.FrozenRows.RowBatch
