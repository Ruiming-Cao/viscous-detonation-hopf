import Round2uBatch2261P0
import Round2uBatch2261P1
import Round2uBatch2261P2
import Round2uBatch2261P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2261S0N1536 : Budget r2261Packed 2261 r2261Den 0 1536 96 := @join r2261Packed 2261 r2261Den 0 768 768 48 48 r2261Part0 r2261Part1
private theorem r2261S1536N1172 : Budget r2261Packed 2261 r2261Den 1536 1172 191 := @join r2261Packed 2261 r2261Den 1536 768 404 124 67 r2261Part2 r2261Part3
private theorem r2261S0N2708 : Budget r2261Packed 2261 r2261Den 0 2708 287 := @join r2261Packed 2261 r2261Den 0 1536 1172 96 191 r2261S0N1536 r2261S1536N1172
theorem r2261 : (∑ j : Row, |coeff 2261 j|) ≤ 8/10^11 :=
  close_row 2261 (p:=r2261Packed) (d:=r2261Den) (b:=287) r2261Bits r2261Scale (by decide) r2261S0N2708
#print axioms r2261
end HopfSpec.MixedReport.FrozenRows.RowBatch
