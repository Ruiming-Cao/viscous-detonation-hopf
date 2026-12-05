import Round2uBatch2014P0
import Round2uBatch2014P1
import Round2uBatch2014P2
import Round2uBatch2014P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2014S0N1536 : Budget r2014Packed 2014 r2014Den 0 1536 96 := @join r2014Packed 2014 r2014Den 0 768 768 48 48 r2014Part0 r2014Part1
private theorem r2014S1536N1172 : Budget r2014Packed 2014 r2014Den 1536 1172 701 := @join r2014Packed 2014 r2014Den 1536 768 404 676 25 r2014Part2 r2014Part3
private theorem r2014S0N2708 : Budget r2014Packed 2014 r2014Den 0 2708 797 := @join r2014Packed 2014 r2014Den 0 1536 1172 96 701 r2014S0N1536 r2014S1536N1172
theorem r2014 : (∑ j : Row, |coeff 2014 j|) ≤ 8/10^11 :=
  close_row 2014 (p:=r2014Packed) (d:=r2014Den) (b:=797) r2014Bits r2014Scale (by decide) r2014S0N2708
#print axioms r2014
end HopfSpec.MixedReport.FrozenRows.RowBatch
