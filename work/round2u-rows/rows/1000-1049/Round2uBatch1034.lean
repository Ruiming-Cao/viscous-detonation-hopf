import Round2uBatch1034P0
import Round2uBatch1034P1
import Round2uBatch1034P2
import Round2uBatch1034P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1034S0N1536 : Budget r1034Packed 1034 r1034Den 0 1536 1735 := @join r1034Packed 1034 r1034Den 0 768 768 48 1687 r1034Part0 r1034Part1
private theorem r1034S1536N1172 : Budget r1034Packed 1034 r1034Den 1536 1172 2355 := @join r1034Packed 1034 r1034Den 1536 768 404 2329 26 r1034Part2 r1034Part3
private theorem r1034S0N2708 : Budget r1034Packed 1034 r1034Den 0 2708 4090 := @join r1034Packed 1034 r1034Den 0 1536 1172 1735 2355 r1034S0N1536 r1034S1536N1172
theorem r1034 : (∑ j : Row, |coeff 1034 j|) ≤ 8/10^11 :=
  close_row 1034 (p:=r1034Packed) (d:=r1034Den) (b:=4090) r1034Bits r1034Scale (by decide) r1034S0N2708
#print axioms r1034
end HopfSpec.MixedReport.FrozenRows.RowBatch
