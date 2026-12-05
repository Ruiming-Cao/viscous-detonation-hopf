import Round2uBatch2499P0
import Round2uBatch2499P1
import Round2uBatch2499P2
import Round2uBatch2499P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2499S0N1536 : Budget r2499Packed 2499 r2499Den 0 1536 96 := @join r2499Packed 2499 r2499Den 0 768 768 48 48 r2499Part0 r2499Part1
private theorem r2499S1536N1172 : Budget r2499Packed 2499 r2499Den 1536 1172 1752 := @join r2499Packed 2499 r2499Den 1536 768 404 48 1704 r2499Part2 r2499Part3
private theorem r2499S0N2708 : Budget r2499Packed 2499 r2499Den 0 2708 1848 := @join r2499Packed 2499 r2499Den 0 1536 1172 96 1752 r2499S0N1536 r2499S1536N1172
theorem r2499 : (∑ j : Row, |coeff 2499 j|) ≤ 8/10^11 :=
  close_row 2499 (p:=r2499Packed) (d:=r2499Den) (b:=1848) r2499Bits r2499Scale (by decide) r2499S0N2708
#print axioms r2499
end HopfSpec.MixedReport.FrozenRows.RowBatch
