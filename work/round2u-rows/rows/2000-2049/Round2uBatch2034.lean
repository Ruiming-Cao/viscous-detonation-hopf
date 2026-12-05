import Round2uBatch2034P0
import Round2uBatch2034P1
import Round2uBatch2034P2
import Round2uBatch2034P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2034S0N1536 : Budget r2034Packed 2034 r2034Den 0 1536 96 := @join r2034Packed 2034 r2034Den 0 768 768 48 48 r2034Part0 r2034Part1
private theorem r2034S1536N1172 : Budget r2034Packed 2034 r2034Den 1536 1172 639 := @join r2034Packed 2034 r2034Den 1536 768 404 614 25 r2034Part2 r2034Part3
private theorem r2034S0N2708 : Budget r2034Packed 2034 r2034Den 0 2708 735 := @join r2034Packed 2034 r2034Den 0 1536 1172 96 639 r2034S0N1536 r2034S1536N1172
theorem r2034 : (∑ j : Row, |coeff 2034 j|) ≤ 8/10^11 :=
  close_row 2034 (p:=r2034Packed) (d:=r2034Den) (b:=735) r2034Bits r2034Scale (by decide) r2034S0N2708
#print axioms r2034
end HopfSpec.MixedReport.FrozenRows.RowBatch
