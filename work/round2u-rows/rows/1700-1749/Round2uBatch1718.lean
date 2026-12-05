import Round2uBatch1718P0
import Round2uBatch1718P1
import Round2uBatch1718P2
import Round2uBatch1718P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1718S0N1536 : Budget r1718Packed 1718 r1718Den 0 1536 96 := @join r1718Packed 1718 r1718Den 0 768 768 48 48 r1718Part0 r1718Part1
private theorem r1718S1536N1172 : Budget r1718Packed 1718 r1718Den 1536 1172 1673 := @join r1718Packed 1718 r1718Den 1536 768 404 1647 26 r1718Part2 r1718Part3
private theorem r1718S0N2708 : Budget r1718Packed 1718 r1718Den 0 2708 1769 := @join r1718Packed 1718 r1718Den 0 1536 1172 96 1673 r1718S0N1536 r1718S1536N1172
theorem r1718 : (∑ j : Row, |coeff 1718 j|) ≤ 8/10^11 :=
  close_row 1718 (p:=r1718Packed) (d:=r1718Den) (b:=1769) r1718Bits r1718Scale (by decide) r1718S0N2708
#print axioms r1718
end HopfSpec.MixedReport.FrozenRows.RowBatch
