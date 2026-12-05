import Round2uBatch2488P0
import Round2uBatch2488P1
import Round2uBatch2488P2
import Round2uBatch2488P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2488S0N1536 : Budget r2488Packed 2488 r2488Den 0 1536 96 := @join r2488Packed 2488 r2488Den 0 768 768 48 48 r2488Part0 r2488Part1
private theorem r2488S1536N1172 : Budget r2488Packed 2488 r2488Den 1536 1172 1023 := @join r2488Packed 2488 r2488Den 1536 768 404 48 975 r2488Part2 r2488Part3
private theorem r2488S0N2708 : Budget r2488Packed 2488 r2488Den 0 2708 1119 := @join r2488Packed 2488 r2488Den 0 1536 1172 96 1023 r2488S0N1536 r2488S1536N1172
theorem r2488 : (∑ j : Row, |coeff 2488 j|) ≤ 8/10^11 :=
  close_row 2488 (p:=r2488Packed) (d:=r2488Den) (b:=1119) r2488Bits r2488Scale (by decide) r2488S0N2708
#print axioms r2488
end HopfSpec.MixedReport.FrozenRows.RowBatch
