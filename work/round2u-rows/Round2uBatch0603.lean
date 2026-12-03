import Round2uBatch0603P0
import Round2uBatch0603P1
import Round2uBatch0603P2
import Round2uBatch0603P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0603S0N1536 : Budget r0603Packed 603 r0603Den 0 1536 1007 := @join r0603Packed 603 r0603Den 0 768 768 238 769 r0603Part0 r0603Part1
private theorem r0603S1536N1172 : Budget r0603Packed 603 r0603Den 1536 1172 750 := @join r0603Packed 603 r0603Den 1536 768 404 725 25 r0603Part2 r0603Part3
private theorem r0603S0N2708 : Budget r0603Packed 603 r0603Den 0 2708 1757 := @join r0603Packed 603 r0603Den 0 1536 1172 1007 750 r0603S0N1536 r0603S1536N1172
theorem r0603 : (∑ j : Row, |coeff 603 j|) ≤ 8/10^11 :=
  close_row 603 (p:=r0603Packed) (d:=r0603Den) (b:=1757) r0603Bits r0603Scale (by decide) r0603S0N2708
#print axioms r0603
end HopfSpec.MixedReport.FrozenRows.RowBatch
