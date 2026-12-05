import Round2uBatch2122P0
import Round2uBatch2122P1
import Round2uBatch2122P2
import Round2uBatch2122P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2122S0N1536 : Budget r2122Packed 2122 r2122Den 0 1536 96 := @join r2122Packed 2122 r2122Den 0 768 768 48 48 r2122Part0 r2122Part1
private theorem r2122S1536N1172 : Budget r2122Packed 2122 r2122Den 1536 1172 363 := @join r2122Packed 2122 r2122Den 1536 768 404 338 25 r2122Part2 r2122Part3
private theorem r2122S0N2708 : Budget r2122Packed 2122 r2122Den 0 2708 459 := @join r2122Packed 2122 r2122Den 0 1536 1172 96 363 r2122S0N1536 r2122S1536N1172
theorem r2122 : (∑ j : Row, |coeff 2122 j|) ≤ 8/10^11 :=
  close_row 2122 (p:=r2122Packed) (d:=r2122Den) (b:=459) r2122Bits r2122Scale (by decide) r2122S0N2708
#print axioms r2122
end HopfSpec.MixedReport.FrozenRows.RowBatch
