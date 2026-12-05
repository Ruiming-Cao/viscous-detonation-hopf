import Round2uBatch1835P0
import Round2uBatch1835P1
import Round2uBatch1835P2
import Round2uBatch1835P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1835S0N1536 : Budget r1835Packed 1835 r1835Den 0 1536 96 := @join r1835Packed 1835 r1835Den 0 768 768 48 48 r1835Part0 r1835Part1
private theorem r1835S1536N1172 : Budget r1835Packed 1835 r1835Den 1536 1172 528 := @join r1835Packed 1835 r1835Den 1536 768 404 503 25 r1835Part2 r1835Part3
private theorem r1835S0N2708 : Budget r1835Packed 1835 r1835Den 0 2708 624 := @join r1835Packed 1835 r1835Den 0 1536 1172 96 528 r1835S0N1536 r1835S1536N1172
theorem r1835 : (∑ j : Row, |coeff 1835 j|) ≤ 8/10^11 :=
  close_row 1835 (p:=r1835Packed) (d:=r1835Den) (b:=624) r1835Bits r1835Scale (by decide) r1835S0N2708
#print axioms r1835
end HopfSpec.MixedReport.FrozenRows.RowBatch
