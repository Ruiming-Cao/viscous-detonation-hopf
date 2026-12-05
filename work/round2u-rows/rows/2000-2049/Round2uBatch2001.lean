import Round2uBatch2001P0
import Round2uBatch2001P1
import Round2uBatch2001P2
import Round2uBatch2001P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2001S0N1536 : Budget r2001Packed 2001 r2001Den 0 1536 96 := @join r2001Packed 2001 r2001Den 0 768 768 48 48 r2001Part0 r2001Part1
private theorem r2001S1536N1172 : Budget r2001Packed 2001 r2001Den 1536 1172 554 := @join r2001Packed 2001 r2001Den 1536 768 404 529 25 r2001Part2 r2001Part3
private theorem r2001S0N2708 : Budget r2001Packed 2001 r2001Den 0 2708 650 := @join r2001Packed 2001 r2001Den 0 1536 1172 96 554 r2001S0N1536 r2001S1536N1172
theorem r2001 : (∑ j : Row, |coeff 2001 j|) ≤ 8/10^11 :=
  close_row 2001 (p:=r2001Packed) (d:=r2001Den) (b:=650) r2001Bits r2001Scale (by decide) r2001S0N2708
#print axioms r2001
end HopfSpec.MixedReport.FrozenRows.RowBatch
