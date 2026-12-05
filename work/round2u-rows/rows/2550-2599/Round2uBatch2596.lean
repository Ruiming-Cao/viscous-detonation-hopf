import Round2uBatch2596P0
import Round2uBatch2596P1
import Round2uBatch2596P2
import Round2uBatch2596P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2596S0N1536 : Budget r2596Packed 2596 r2596Den 0 1536 96 := @join r2596Packed 2596 r2596Den 0 768 768 48 48 r2596Part0 r2596Part1
private theorem r2596S1536N1172 : Budget r2596Packed 2596 r2596Den 1536 1172 555 := @join r2596Packed 2596 r2596Den 1536 768 404 48 507 r2596Part2 r2596Part3
private theorem r2596S0N2708 : Budget r2596Packed 2596 r2596Den 0 2708 651 := @join r2596Packed 2596 r2596Den 0 1536 1172 96 555 r2596S0N1536 r2596S1536N1172
theorem r2596 : (∑ j : Row, |coeff 2596 j|) ≤ 8/10^11 :=
  close_row 2596 (p:=r2596Packed) (d:=r2596Den) (b:=651) r2596Bits r2596Scale (by decide) r2596S0N2708
#print axioms r2596
end HopfSpec.MixedReport.FrozenRows.RowBatch
