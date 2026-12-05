import Round2uBatch2603P0
import Round2uBatch2603P1
import Round2uBatch2603P2
import Round2uBatch2603P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2603S0N1536 : Budget r2603Packed 2603 r2603Den 0 1536 96 := @join r2603Packed 2603 r2603Den 0 768 768 48 48 r2603Part0 r2603Part1
private theorem r2603S1536N1172 : Budget r2603Packed 2603 r2603Den 1536 1172 860 := @join r2603Packed 2603 r2603Den 1536 768 404 48 812 r2603Part2 r2603Part3
private theorem r2603S0N2708 : Budget r2603Packed 2603 r2603Den 0 2708 956 := @join r2603Packed 2603 r2603Den 0 1536 1172 96 860 r2603S0N1536 r2603S1536N1172
theorem r2603 : (∑ j : Row, |coeff 2603 j|) ≤ 8/10^11 :=
  close_row 2603 (p:=r2603Packed) (d:=r2603Den) (b:=956) r2603Bits r2603Scale (by decide) r2603S0N2708
#print axioms r2603
end HopfSpec.MixedReport.FrozenRows.RowBatch
