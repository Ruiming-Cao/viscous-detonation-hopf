import Round2uBatch2684P0
import Round2uBatch2684P1
import Round2uBatch2684P2
import Round2uBatch2684P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2684S0N1536 : Budget r2684Packed 2684 r2684Den 0 1536 96 := @join r2684Packed 2684 r2684Den 0 768 768 48 48 r2684Part0 r2684Part1
private theorem r2684S1536N1172 : Budget r2684Packed 2684 r2684Den 1536 1172 372 := @join r2684Packed 2684 r2684Den 1536 768 404 48 324 r2684Part2 r2684Part3
private theorem r2684S0N2708 : Budget r2684Packed 2684 r2684Den 0 2708 468 := @join r2684Packed 2684 r2684Den 0 1536 1172 96 372 r2684S0N1536 r2684S1536N1172
theorem r2684 : (∑ j : Row, |coeff 2684 j|) ≤ 8/10^11 :=
  close_row 2684 (p:=r2684Packed) (d:=r2684Den) (b:=468) r2684Bits r2684Scale (by decide) r2684S0N2708
#print axioms r2684
end HopfSpec.MixedReport.FrozenRows.RowBatch
