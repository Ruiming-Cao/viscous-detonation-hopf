import Round2uBatch2607P0
import Round2uBatch2607P1
import Round2uBatch2607P2
import Round2uBatch2607P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2607S0N1536 : Budget r2607Packed 2607 r2607Den 0 1536 96 := @join r2607Packed 2607 r2607Den 0 768 768 48 48 r2607Part0 r2607Part1
private theorem r2607S1536N1172 : Budget r2607Packed 2607 r2607Den 1536 1172 991 := @join r2607Packed 2607 r2607Den 1536 768 404 48 943 r2607Part2 r2607Part3
private theorem r2607S0N2708 : Budget r2607Packed 2607 r2607Den 0 2708 1087 := @join r2607Packed 2607 r2607Den 0 1536 1172 96 991 r2607S0N1536 r2607S1536N1172
theorem r2607 : (∑ j : Row, |coeff 2607 j|) ≤ 8/10^11 :=
  close_row 2607 (p:=r2607Packed) (d:=r2607Den) (b:=1087) r2607Bits r2607Scale (by decide) r2607S0N2708
#print axioms r2607
end HopfSpec.MixedReport.FrozenRows.RowBatch
