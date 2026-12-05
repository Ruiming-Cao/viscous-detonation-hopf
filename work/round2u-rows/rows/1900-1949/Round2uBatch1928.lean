import Round2uBatch1928P0
import Round2uBatch1928P1
import Round2uBatch1928P2
import Round2uBatch1928P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1928S0N1536 : Budget r1928Packed 1928 r1928Den 0 1536 96 := @join r1928Packed 1928 r1928Den 0 768 768 48 48 r1928Part0 r1928Part1
private theorem r1928S1536N1172 : Budget r1928Packed 1928 r1928Den 1536 1172 317 := @join r1928Packed 1928 r1928Den 1536 768 404 292 25 r1928Part2 r1928Part3
private theorem r1928S0N2708 : Budget r1928Packed 1928 r1928Den 0 2708 413 := @join r1928Packed 1928 r1928Den 0 1536 1172 96 317 r1928S0N1536 r1928S1536N1172
theorem r1928 : (∑ j : Row, |coeff 1928 j|) ≤ 8/10^11 :=
  close_row 1928 (p:=r1928Packed) (d:=r1928Den) (b:=413) r1928Bits r1928Scale (by decide) r1928S0N2708
#print axioms r1928
end HopfSpec.MixedReport.FrozenRows.RowBatch
