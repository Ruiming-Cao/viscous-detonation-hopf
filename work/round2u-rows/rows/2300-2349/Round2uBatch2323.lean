import Round2uBatch2323P0
import Round2uBatch2323P1
import Round2uBatch2323P2
import Round2uBatch2323P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2323S0N1536 : Budget r2323Packed 2323 r2323Den 0 1536 96 := @join r2323Packed 2323 r2323Den 0 768 768 48 48 r2323Part0 r2323Part1
private theorem r2323S1536N1172 : Budget r2323Packed 2323 r2323Den 1536 1172 227 := @join r2323Packed 2323 r2323Den 1536 768 404 54 173 r2323Part2 r2323Part3
private theorem r2323S0N2708 : Budget r2323Packed 2323 r2323Den 0 2708 323 := @join r2323Packed 2323 r2323Den 0 1536 1172 96 227 r2323S0N1536 r2323S1536N1172
theorem r2323 : (∑ j : Row, |coeff 2323 j|) ≤ 8/10^11 :=
  close_row 2323 (p:=r2323Packed) (d:=r2323Den) (b:=323) r2323Bits r2323Scale (by decide) r2323S0N2708
#print axioms r2323
end HopfSpec.MixedReport.FrozenRows.RowBatch
