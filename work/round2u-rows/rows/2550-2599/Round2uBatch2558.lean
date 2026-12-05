import Round2uBatch2558P0
import Round2uBatch2558P1
import Round2uBatch2558P2
import Round2uBatch2558P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2558S0N1536 : Budget r2558Packed 2558 r2558Den 0 1536 96 := @join r2558Packed 2558 r2558Den 0 768 768 48 48 r2558Part0 r2558Part1
private theorem r2558S1536N1172 : Budget r2558Packed 2558 r2558Den 1536 1172 5239 := @join r2558Packed 2558 r2558Den 1536 768 404 48 5191 r2558Part2 r2558Part3
private theorem r2558S0N2708 : Budget r2558Packed 2558 r2558Den 0 2708 5335 := @join r2558Packed 2558 r2558Den 0 1536 1172 96 5239 r2558S0N1536 r2558S1536N1172
theorem r2558 : (∑ j : Row, |coeff 2558 j|) ≤ 8/10^11 :=
  close_row 2558 (p:=r2558Packed) (d:=r2558Den) (b:=5335) r2558Bits r2558Scale (by decide) r2558S0N2708
#print axioms r2558
end HopfSpec.MixedReport.FrozenRows.RowBatch
