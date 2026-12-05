import Round2uBatch2009P0
import Round2uBatch2009P1
import Round2uBatch2009P2
import Round2uBatch2009P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2009S0N1536 : Budget r2009Packed 2009 r2009Den 0 1536 96 := @join r2009Packed 2009 r2009Den 0 768 768 48 48 r2009Part0 r2009Part1
private theorem r2009S1536N1172 : Budget r2009Packed 2009 r2009Den 1536 1172 423 := @join r2009Packed 2009 r2009Den 1536 768 404 398 25 r2009Part2 r2009Part3
private theorem r2009S0N2708 : Budget r2009Packed 2009 r2009Den 0 2708 519 := @join r2009Packed 2009 r2009Den 0 1536 1172 96 423 r2009S0N1536 r2009S1536N1172
theorem r2009 : (∑ j : Row, |coeff 2009 j|) ≤ 8/10^11 :=
  close_row 2009 (p:=r2009Packed) (d:=r2009Den) (b:=519) r2009Bits r2009Scale (by decide) r2009S0N2708
#print axioms r2009
end HopfSpec.MixedReport.FrozenRows.RowBatch
