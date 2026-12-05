import Round2uBatch2475P0
import Round2uBatch2475P1
import Round2uBatch2475P2
import Round2uBatch2475P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2475S0N1536 : Budget r2475Packed 2475 r2475Den 0 1536 96 := @join r2475Packed 2475 r2475Den 0 768 768 48 48 r2475Part0 r2475Part1
private theorem r2475S1536N1172 : Budget r2475Packed 2475 r2475Den 1536 1172 1805 := @join r2475Packed 2475 r2475Den 1536 768 404 48 1757 r2475Part2 r2475Part3
private theorem r2475S0N2708 : Budget r2475Packed 2475 r2475Den 0 2708 1901 := @join r2475Packed 2475 r2475Den 0 1536 1172 96 1805 r2475S0N1536 r2475S1536N1172
theorem r2475 : (∑ j : Row, |coeff 2475 j|) ≤ 8/10^11 :=
  close_row 2475 (p:=r2475Packed) (d:=r2475Den) (b:=1901) r2475Bits r2475Scale (by decide) r2475S0N2708
#print axioms r2475
end HopfSpec.MixedReport.FrozenRows.RowBatch
