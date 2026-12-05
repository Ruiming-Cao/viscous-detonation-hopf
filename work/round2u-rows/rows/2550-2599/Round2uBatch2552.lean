import Round2uBatch2552P0
import Round2uBatch2552P1
import Round2uBatch2552P2
import Round2uBatch2552P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2552S0N1536 : Budget r2552Packed 2552 r2552Den 0 1536 96 := @join r2552Packed 2552 r2552Den 0 768 768 48 48 r2552Part0 r2552Part1
private theorem r2552S1536N1172 : Budget r2552Packed 2552 r2552Den 1536 1172 846 := @join r2552Packed 2552 r2552Den 1536 768 404 48 798 r2552Part2 r2552Part3
private theorem r2552S0N2708 : Budget r2552Packed 2552 r2552Den 0 2708 942 := @join r2552Packed 2552 r2552Den 0 1536 1172 96 846 r2552S0N1536 r2552S1536N1172
theorem r2552 : (∑ j : Row, |coeff 2552 j|) ≤ 8/10^11 :=
  close_row 2552 (p:=r2552Packed) (d:=r2552Den) (b:=942) r2552Bits r2552Scale (by decide) r2552S0N2708
#print axioms r2552
end HopfSpec.MixedReport.FrozenRows.RowBatch
