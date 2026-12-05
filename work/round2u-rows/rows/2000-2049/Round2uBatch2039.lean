import Round2uBatch2039P0
import Round2uBatch2039P1
import Round2uBatch2039P2
import Round2uBatch2039P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2039S0N1536 : Budget r2039Packed 2039 r2039Den 0 1536 96 := @join r2039Packed 2039 r2039Den 0 768 768 48 48 r2039Part0 r2039Part1
private theorem r2039S1536N1172 : Budget r2039Packed 2039 r2039Den 1536 1172 252 := @join r2039Packed 2039 r2039Den 1536 768 404 227 25 r2039Part2 r2039Part3
private theorem r2039S0N2708 : Budget r2039Packed 2039 r2039Den 0 2708 348 := @join r2039Packed 2039 r2039Den 0 1536 1172 96 252 r2039S0N1536 r2039S1536N1172
theorem r2039 : (∑ j : Row, |coeff 2039 j|) ≤ 8/10^11 :=
  close_row 2039 (p:=r2039Packed) (d:=r2039Den) (b:=348) r2039Bits r2039Scale (by decide) r2039S0N2708
#print axioms r2039
end HopfSpec.MixedReport.FrozenRows.RowBatch
