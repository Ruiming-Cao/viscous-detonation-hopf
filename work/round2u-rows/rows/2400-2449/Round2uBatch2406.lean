import Round2uBatch2406P0
import Round2uBatch2406P1
import Round2uBatch2406P2
import Round2uBatch2406P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2406S0N1536 : Budget r2406Packed 2406 r2406Den 0 1536 96 := @join r2406Packed 2406 r2406Den 0 768 768 48 48 r2406Part0 r2406Part1
private theorem r2406S1536N1172 : Budget r2406Packed 2406 r2406Den 1536 1172 1957 := @join r2406Packed 2406 r2406Den 1536 768 404 48 1909 r2406Part2 r2406Part3
private theorem r2406S0N2708 : Budget r2406Packed 2406 r2406Den 0 2708 2053 := @join r2406Packed 2406 r2406Den 0 1536 1172 96 1957 r2406S0N1536 r2406S1536N1172
theorem r2406 : (∑ j : Row, |coeff 2406 j|) ≤ 8/10^11 :=
  close_row 2406 (p:=r2406Packed) (d:=r2406Den) (b:=2053) r2406Bits r2406Scale (by decide) r2406S0N2708
#print axioms r2406
end HopfSpec.MixedReport.FrozenRows.RowBatch
