import Round2uBatch1719P0
import Round2uBatch1719P1
import Round2uBatch1719P2
import Round2uBatch1719P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1719S0N1536 : Budget r1719Packed 1719 r1719Den 0 1536 96 := @join r1719Packed 1719 r1719Den 0 768 768 48 48 r1719Part0 r1719Part1
private theorem r1719S1536N1172 : Budget r1719Packed 1719 r1719Den 1536 1172 666 := @join r1719Packed 1719 r1719Den 1536 768 404 641 25 r1719Part2 r1719Part3
private theorem r1719S0N2708 : Budget r1719Packed 1719 r1719Den 0 2708 762 := @join r1719Packed 1719 r1719Den 0 1536 1172 96 666 r1719S0N1536 r1719S1536N1172
theorem r1719 : (∑ j : Row, |coeff 1719 j|) ≤ 8/10^11 :=
  close_row 1719 (p:=r1719Packed) (d:=r1719Den) (b:=762) r1719Bits r1719Scale (by decide) r1719S0N2708
#print axioms r1719
end HopfSpec.MixedReport.FrozenRows.RowBatch
