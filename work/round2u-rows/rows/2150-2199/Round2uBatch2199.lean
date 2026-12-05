import Round2uBatch2199P0
import Round2uBatch2199P1
import Round2uBatch2199P2
import Round2uBatch2199P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2199S0N1536 : Budget r2199Packed 2199 r2199Den 0 1536 96 := @join r2199Packed 2199 r2199Den 0 768 768 48 48 r2199Part0 r2199Part1
private theorem r2199S1536N1172 : Budget r2199Packed 2199 r2199Den 1536 1172 138 := @join r2199Packed 2199 r2199Den 1536 768 404 113 25 r2199Part2 r2199Part3
private theorem r2199S0N2708 : Budget r2199Packed 2199 r2199Den 0 2708 234 := @join r2199Packed 2199 r2199Den 0 1536 1172 96 138 r2199S0N1536 r2199S1536N1172
theorem r2199 : (∑ j : Row, |coeff 2199 j|) ≤ 8/10^11 :=
  close_row 2199 (p:=r2199Packed) (d:=r2199Den) (b:=234) r2199Bits r2199Scale (by decide) r2199S0N2708
#print axioms r2199
end HopfSpec.MixedReport.FrozenRows.RowBatch
