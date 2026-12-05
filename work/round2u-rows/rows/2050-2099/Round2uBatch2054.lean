import Round2uBatch2054P0
import Round2uBatch2054P1
import Round2uBatch2054P2
import Round2uBatch2054P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2054S0N1536 : Budget r2054Packed 2054 r2054Den 0 1536 96 := @join r2054Packed 2054 r2054Den 0 768 768 48 48 r2054Part0 r2054Part1
private theorem r2054S1536N1172 : Budget r2054Packed 2054 r2054Den 1536 1172 614 := @join r2054Packed 2054 r2054Den 1536 768 404 589 25 r2054Part2 r2054Part3
private theorem r2054S0N2708 : Budget r2054Packed 2054 r2054Den 0 2708 710 := @join r2054Packed 2054 r2054Den 0 1536 1172 96 614 r2054S0N1536 r2054S1536N1172
theorem r2054 : (∑ j : Row, |coeff 2054 j|) ≤ 8/10^11 :=
  close_row 2054 (p:=r2054Packed) (d:=r2054Den) (b:=710) r2054Bits r2054Scale (by decide) r2054S0N2708
#print axioms r2054
end HopfSpec.MixedReport.FrozenRows.RowBatch
