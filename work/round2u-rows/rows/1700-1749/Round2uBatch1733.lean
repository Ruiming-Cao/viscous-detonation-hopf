import Round2uBatch1733P0
import Round2uBatch1733P1
import Round2uBatch1733P2
import Round2uBatch1733P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1733S0N1536 : Budget r1733Packed 1733 r1733Den 0 1536 96 := @join r1733Packed 1733 r1733Den 0 768 768 48 48 r1733Part0 r1733Part1
private theorem r1733S1536N1172 : Budget r1733Packed 1733 r1733Den 1536 1172 1059 := @join r1733Packed 1733 r1733Den 1536 768 404 1033 26 r1733Part2 r1733Part3
private theorem r1733S0N2708 : Budget r1733Packed 1733 r1733Den 0 2708 1155 := @join r1733Packed 1733 r1733Den 0 1536 1172 96 1059 r1733S0N1536 r1733S1536N1172
theorem r1733 : (∑ j : Row, |coeff 1733 j|) ≤ 8/10^11 :=
  close_row 1733 (p:=r1733Packed) (d:=r1733Den) (b:=1155) r1733Bits r1733Scale (by decide) r1733S0N2708
#print axioms r1733
end HopfSpec.MixedReport.FrozenRows.RowBatch
