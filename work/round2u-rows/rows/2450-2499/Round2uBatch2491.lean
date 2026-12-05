import Round2uBatch2491P0
import Round2uBatch2491P1
import Round2uBatch2491P2
import Round2uBatch2491P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2491S0N1536 : Budget r2491Packed 2491 r2491Den 0 1536 96 := @join r2491Packed 2491 r2491Den 0 768 768 48 48 r2491Part0 r2491Part1
private theorem r2491S1536N1172 : Budget r2491Packed 2491 r2491Den 1536 1172 1713 := @join r2491Packed 2491 r2491Den 1536 768 404 48 1665 r2491Part2 r2491Part3
private theorem r2491S0N2708 : Budget r2491Packed 2491 r2491Den 0 2708 1809 := @join r2491Packed 2491 r2491Den 0 1536 1172 96 1713 r2491S0N1536 r2491S1536N1172
theorem r2491 : (∑ j : Row, |coeff 2491 j|) ≤ 8/10^11 :=
  close_row 2491 (p:=r2491Packed) (d:=r2491Den) (b:=1809) r2491Bits r2491Scale (by decide) r2491S0N2708
#print axioms r2491
end HopfSpec.MixedReport.FrozenRows.RowBatch
