import Round2uBatch2348P0
import Round2uBatch2348P1
import Round2uBatch2348P2
import Round2uBatch2348P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2348S0N1536 : Budget r2348Packed 2348 r2348Den 0 1536 96 := @join r2348Packed 2348 r2348Den 0 768 768 48 48 r2348Part0 r2348Part1
private theorem r2348S1536N1172 : Budget r2348Packed 2348 r2348Den 1536 1172 223 := @join r2348Packed 2348 r2348Den 1536 768 404 48 175 r2348Part2 r2348Part3
private theorem r2348S0N2708 : Budget r2348Packed 2348 r2348Den 0 2708 319 := @join r2348Packed 2348 r2348Den 0 1536 1172 96 223 r2348S0N1536 r2348S1536N1172
theorem r2348 : (∑ j : Row, |coeff 2348 j|) ≤ 8/10^11 :=
  close_row 2348 (p:=r2348Packed) (d:=r2348Den) (b:=319) r2348Bits r2348Scale (by decide) r2348S0N2708
#print axioms r2348
end HopfSpec.MixedReport.FrozenRows.RowBatch
