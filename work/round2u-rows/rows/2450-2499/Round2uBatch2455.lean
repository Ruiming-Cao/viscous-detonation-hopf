import Round2uBatch2455P0
import Round2uBatch2455P1
import Round2uBatch2455P2
import Round2uBatch2455P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2455S0N1536 : Budget r2455Packed 2455 r2455Den 0 1536 96 := @join r2455Packed 2455 r2455Den 0 768 768 48 48 r2455Part0 r2455Part1
private theorem r2455S1536N1172 : Budget r2455Packed 2455 r2455Den 1536 1172 1582 := @join r2455Packed 2455 r2455Den 1536 768 404 48 1534 r2455Part2 r2455Part3
private theorem r2455S0N2708 : Budget r2455Packed 2455 r2455Den 0 2708 1678 := @join r2455Packed 2455 r2455Den 0 1536 1172 96 1582 r2455S0N1536 r2455S1536N1172
theorem r2455 : (∑ j : Row, |coeff 2455 j|) ≤ 8/10^11 :=
  close_row 2455 (p:=r2455Packed) (d:=r2455Den) (b:=1678) r2455Bits r2455Scale (by decide) r2455S0N2708
#print axioms r2455
end HopfSpec.MixedReport.FrozenRows.RowBatch
