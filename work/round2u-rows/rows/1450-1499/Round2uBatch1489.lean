import Round2uBatch1489P0
import Round2uBatch1489P1
import Round2uBatch1489P2
import Round2uBatch1489P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1489S0N1536 : Budget r1489Packed 1489 r1489Den 0 1536 200 := @join r1489Packed 1489 r1489Den 0 768 768 48 152 r1489Part0 r1489Part1
private theorem r1489S1536N1172 : Budget r1489Packed 1489 r1489Den 1536 1172 1404 := @join r1489Packed 1489 r1489Den 1536 768 404 1379 25 r1489Part2 r1489Part3
private theorem r1489S0N2708 : Budget r1489Packed 1489 r1489Den 0 2708 1604 := @join r1489Packed 1489 r1489Den 0 1536 1172 200 1404 r1489S0N1536 r1489S1536N1172
theorem r1489 : (∑ j : Row, |coeff 1489 j|) ≤ 8/10^11 :=
  close_row 1489 (p:=r1489Packed) (d:=r1489Den) (b:=1604) r1489Bits r1489Scale (by decide) r1489S0N2708
#print axioms r1489
end HopfSpec.MixedReport.FrozenRows.RowBatch
