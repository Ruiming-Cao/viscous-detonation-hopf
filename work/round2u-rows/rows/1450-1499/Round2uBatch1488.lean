import Round2uBatch1488P0
import Round2uBatch1488P1
import Round2uBatch1488P2
import Round2uBatch1488P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1488S0N1536 : Budget r1488Packed 1488 r1488Den 0 1536 132 := @join r1488Packed 1488 r1488Den 0 768 768 48 84 r1488Part0 r1488Part1
private theorem r1488S1536N1172 : Budget r1488Packed 1488 r1488Den 1536 1172 634 := @join r1488Packed 1488 r1488Den 1536 768 404 609 25 r1488Part2 r1488Part3
private theorem r1488S0N2708 : Budget r1488Packed 1488 r1488Den 0 2708 766 := @join r1488Packed 1488 r1488Den 0 1536 1172 132 634 r1488S0N1536 r1488S1536N1172
theorem r1488 : (∑ j : Row, |coeff 1488 j|) ≤ 8/10^11 :=
  close_row 1488 (p:=r1488Packed) (d:=r1488Den) (b:=766) r1488Bits r1488Scale (by decide) r1488S0N2708
#print axioms r1488
end HopfSpec.MixedReport.FrozenRows.RowBatch
