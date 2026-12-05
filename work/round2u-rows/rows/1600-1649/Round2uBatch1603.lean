import Round2uBatch1603P0
import Round2uBatch1603P1
import Round2uBatch1603P2
import Round2uBatch1603P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1603S0N1536 : Budget r1603Packed 1603 r1603Den 0 1536 96 := @join r1603Packed 1603 r1603Den 0 768 768 48 48 r1603Part0 r1603Part1
private theorem r1603S1536N1172 : Budget r1603Packed 1603 r1603Den 1536 1172 693 := @join r1603Packed 1603 r1603Den 1536 768 404 668 25 r1603Part2 r1603Part3
private theorem r1603S0N2708 : Budget r1603Packed 1603 r1603Den 0 2708 789 := @join r1603Packed 1603 r1603Den 0 1536 1172 96 693 r1603S0N1536 r1603S1536N1172
theorem r1603 : (∑ j : Row, |coeff 1603 j|) ≤ 8/10^11 :=
  close_row 1603 (p:=r1603Packed) (d:=r1603Den) (b:=789) r1603Bits r1603Scale (by decide) r1603S0N2708
#print axioms r1603
end HopfSpec.MixedReport.FrozenRows.RowBatch
