import Round2uBatch1678P0
import Round2uBatch1678P1
import Round2uBatch1678P2
import Round2uBatch1678P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1678S0N1536 : Budget r1678Packed 1678 r1678Den 0 1536 96 := @join r1678Packed 1678 r1678Den 0 768 768 48 48 r1678Part0 r1678Part1
private theorem r1678S1536N1172 : Budget r1678Packed 1678 r1678Den 1536 1172 1822 := @join r1678Packed 1678 r1678Den 1536 768 404 1796 26 r1678Part2 r1678Part3
private theorem r1678S0N2708 : Budget r1678Packed 1678 r1678Den 0 2708 1918 := @join r1678Packed 1678 r1678Den 0 1536 1172 96 1822 r1678S0N1536 r1678S1536N1172
theorem r1678 : (∑ j : Row, |coeff 1678 j|) ≤ 8/10^11 :=
  close_row 1678 (p:=r1678Packed) (d:=r1678Den) (b:=1918) r1678Bits r1678Scale (by decide) r1678S0N2708
#print axioms r1678
end HopfSpec.MixedReport.FrozenRows.RowBatch
