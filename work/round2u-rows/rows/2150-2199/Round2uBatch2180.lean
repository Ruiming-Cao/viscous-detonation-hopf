import Round2uBatch2180P0
import Round2uBatch2180P1
import Round2uBatch2180P2
import Round2uBatch2180P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2180S0N1536 : Budget r2180Packed 2180 r2180Den 0 1536 96 := @join r2180Packed 2180 r2180Den 0 768 768 48 48 r2180Part0 r2180Part1
private theorem r2180S1536N1172 : Budget r2180Packed 2180 r2180Den 1536 1172 107 := @join r2180Packed 2180 r2180Den 1536 768 404 82 25 r2180Part2 r2180Part3
private theorem r2180S0N2708 : Budget r2180Packed 2180 r2180Den 0 2708 203 := @join r2180Packed 2180 r2180Den 0 1536 1172 96 107 r2180S0N1536 r2180S1536N1172
theorem r2180 : (∑ j : Row, |coeff 2180 j|) ≤ 8/10^11 :=
  close_row 2180 (p:=r2180Packed) (d:=r2180Den) (b:=203) r2180Bits r2180Scale (by decide) r2180S0N2708
#print axioms r2180
end HopfSpec.MixedReport.FrozenRows.RowBatch
