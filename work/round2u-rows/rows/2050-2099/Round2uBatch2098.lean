import Round2uBatch2098P0
import Round2uBatch2098P1
import Round2uBatch2098P2
import Round2uBatch2098P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2098S0N1536 : Budget r2098Packed 2098 r2098Den 0 1536 96 := @join r2098Packed 2098 r2098Den 0 768 768 48 48 r2098Part0 r2098Part1
private theorem r2098S1536N1172 : Budget r2098Packed 2098 r2098Den 1536 1172 421 := @join r2098Packed 2098 r2098Den 1536 768 404 395 26 r2098Part2 r2098Part3
private theorem r2098S0N2708 : Budget r2098Packed 2098 r2098Den 0 2708 517 := @join r2098Packed 2098 r2098Den 0 1536 1172 96 421 r2098S0N1536 r2098S1536N1172
theorem r2098 : (∑ j : Row, |coeff 2098 j|) ≤ 8/10^11 :=
  close_row 2098 (p:=r2098Packed) (d:=r2098Den) (b:=517) r2098Bits r2098Scale (by decide) r2098S0N2708
#print axioms r2098
end HopfSpec.MixedReport.FrozenRows.RowBatch
