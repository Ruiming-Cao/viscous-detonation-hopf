import Round2uBatch2707P0
import Round2uBatch2707P1
import Round2uBatch2707P2
import Round2uBatch2707P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2707S0N1536 : Budget r2707Packed 2707 r2707Den 0 1536 96 := @join r2707Packed 2707 r2707Den 0 768 768 48 48 r2707Part0 r2707Part1
private theorem r2707S1536N1172 : Budget r2707Packed 2707 r2707Den 1536 1172 751380 := @join r2707Packed 2707 r2707Den 1536 768 404 48 751332 r2707Part2 r2707Part3
private theorem r2707S0N2708 : Budget r2707Packed 2707 r2707Den 0 2708 751476 := @join r2707Packed 2707 r2707Den 0 1536 1172 96 751380 r2707S0N1536 r2707S1536N1172
theorem r2707 : (∑ j : Row, |coeff 2707 j|) ≤ 8/10^11 :=
  close_row 2707 (p:=r2707Packed) (d:=r2707Den) (b:=751476) r2707Bits r2707Scale (by decide) r2707S0N2708
#print axioms r2707
end HopfSpec.MixedReport.FrozenRows.RowBatch
