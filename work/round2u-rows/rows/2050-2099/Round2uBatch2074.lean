import Round2uBatch2074P0
import Round2uBatch2074P1
import Round2uBatch2074P2
import Round2uBatch2074P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2074S0N1536 : Budget r2074Packed 2074 r2074Den 0 1536 96 := @join r2074Packed 2074 r2074Den 0 768 768 48 48 r2074Part0 r2074Part1
private theorem r2074S1536N1172 : Budget r2074Packed 2074 r2074Den 1536 1172 458 := @join r2074Packed 2074 r2074Den 1536 768 404 432 26 r2074Part2 r2074Part3
private theorem r2074S0N2708 : Budget r2074Packed 2074 r2074Den 0 2708 554 := @join r2074Packed 2074 r2074Den 0 1536 1172 96 458 r2074S0N1536 r2074S1536N1172
theorem r2074 : (∑ j : Row, |coeff 2074 j|) ≤ 8/10^11 :=
  close_row 2074 (p:=r2074Packed) (d:=r2074Den) (b:=554) r2074Bits r2074Scale (by decide) r2074S0N2708
#print axioms r2074
end HopfSpec.MixedReport.FrozenRows.RowBatch
