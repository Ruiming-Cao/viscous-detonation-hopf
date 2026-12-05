import Round2uBatch1586P0
import Round2uBatch1586P1
import Round2uBatch1586P2
import Round2uBatch1586P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1586S0N1536 : Budget r1586Packed 1586 r1586Den 0 1536 96 := @join r1586Packed 1586 r1586Den 0 768 768 48 48 r1586Part0 r1586Part1
private theorem r1586S1536N1172 : Budget r1586Packed 1586 r1586Den 1536 1172 2317 := @join r1586Packed 1586 r1586Den 1536 768 404 2291 26 r1586Part2 r1586Part3
private theorem r1586S0N2708 : Budget r1586Packed 1586 r1586Den 0 2708 2413 := @join r1586Packed 1586 r1586Den 0 1536 1172 96 2317 r1586S0N1536 r1586S1536N1172
theorem r1586 : (∑ j : Row, |coeff 1586 j|) ≤ 8/10^11 :=
  close_row 1586 (p:=r1586Packed) (d:=r1586Den) (b:=2413) r1586Bits r1586Scale (by decide) r1586S0N2708
#print axioms r1586
end HopfSpec.MixedReport.FrozenRows.RowBatch
