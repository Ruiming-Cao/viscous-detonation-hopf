import Round2uBatch1496P0
import Round2uBatch1496P1
import Round2uBatch1496P2
import Round2uBatch1496P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1496S0N1536 : Budget r1496Packed 1496 r1496Den 0 1536 136 := @join r1496Packed 1496 r1496Den 0 768 768 48 88 r1496Part0 r1496Part1
private theorem r1496S1536N1172 : Budget r1496Packed 1496 r1496Den 1536 1172 586 := @join r1496Packed 1496 r1496Den 1536 768 404 561 25 r1496Part2 r1496Part3
private theorem r1496S0N2708 : Budget r1496Packed 1496 r1496Den 0 2708 722 := @join r1496Packed 1496 r1496Den 0 1536 1172 136 586 r1496S0N1536 r1496S1536N1172
theorem r1496 : (∑ j : Row, |coeff 1496 j|) ≤ 8/10^11 :=
  close_row 1496 (p:=r1496Packed) (d:=r1496Den) (b:=722) r1496Bits r1496Scale (by decide) r1496S0N2708
#print axioms r1496
end HopfSpec.MixedReport.FrozenRows.RowBatch
