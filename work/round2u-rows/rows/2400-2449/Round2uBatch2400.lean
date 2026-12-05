import Round2uBatch2400P0
import Round2uBatch2400P1
import Round2uBatch2400P2
import Round2uBatch2400P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2400S0N1536 : Budget r2400Packed 2400 r2400Den 0 1536 96 := @join r2400Packed 2400 r2400Den 0 768 768 48 48 r2400Part0 r2400Part1
private theorem r2400S1536N1172 : Budget r2400Packed 2400 r2400Den 1536 1172 516 := @join r2400Packed 2400 r2400Den 1536 768 404 48 468 r2400Part2 r2400Part3
private theorem r2400S0N2708 : Budget r2400Packed 2400 r2400Den 0 2708 612 := @join r2400Packed 2400 r2400Den 0 1536 1172 96 516 r2400S0N1536 r2400S1536N1172
theorem r2400 : (∑ j : Row, |coeff 2400 j|) ≤ 8/10^11 :=
  close_row 2400 (p:=r2400Packed) (d:=r2400Den) (b:=612) r2400Bits r2400Scale (by decide) r2400S0N2708
#print axioms r2400
end HopfSpec.MixedReport.FrozenRows.RowBatch
