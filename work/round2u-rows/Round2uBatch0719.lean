import Round2uBatch0719P0
import Round2uBatch0719P1
import Round2uBatch0719P2
import Round2uBatch0719P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0719S0N1536 : Budget r0719Packed 719 r0719Den 0 1536 918 := @join r0719Packed 719 r0719Den 0 768 768 132 786 r0719Part0 r0719Part1
private theorem r0719S1536N1172 : Budget r0719Packed 719 r0719Den 1536 1172 790 := @join r0719Packed 719 r0719Den 1536 768 404 765 25 r0719Part2 r0719Part3
private theorem r0719S0N2708 : Budget r0719Packed 719 r0719Den 0 2708 1708 := @join r0719Packed 719 r0719Den 0 1536 1172 918 790 r0719S0N1536 r0719S1536N1172
theorem r0719 : (∑ j : Row, |coeff 719 j|) ≤ 8/10^11 :=
  close_row 719 (p:=r0719Packed) (d:=r0719Den) (b:=1708) r0719Bits r0719Scale (by decide) r0719S0N2708
#print axioms r0719
end HopfSpec.MixedReport.FrozenRows.RowBatch
