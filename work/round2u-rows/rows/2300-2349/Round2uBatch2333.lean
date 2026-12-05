import Round2uBatch2333P0
import Round2uBatch2333P1
import Round2uBatch2333P2
import Round2uBatch2333P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2333S0N1536 : Budget r2333Packed 2333 r2333Den 0 1536 96 := @join r2333Packed 2333 r2333Den 0 768 768 48 48 r2333Part0 r2333Part1
private theorem r2333S1536N1172 : Budget r2333Packed 2333 r2333Den 1536 1172 360 := @join r2333Packed 2333 r2333Den 1536 768 404 48 312 r2333Part2 r2333Part3
private theorem r2333S0N2708 : Budget r2333Packed 2333 r2333Den 0 2708 456 := @join r2333Packed 2333 r2333Den 0 1536 1172 96 360 r2333S0N1536 r2333S1536N1172
theorem r2333 : (∑ j : Row, |coeff 2333 j|) ≤ 8/10^11 :=
  close_row 2333 (p:=r2333Packed) (d:=r2333Den) (b:=456) r2333Bits r2333Scale (by decide) r2333S0N2708
#print axioms r2333
end HopfSpec.MixedReport.FrozenRows.RowBatch
