import Round2uBatch2318P0
import Round2uBatch2318P1
import Round2uBatch2318P2
import Round2uBatch2318P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2318S0N1536 : Budget r2318Packed 2318 r2318Den 0 1536 96 := @join r2318Packed 2318 r2318Den 0 768 768 48 48 r2318Part0 r2318Part1
private theorem r2318S1536N1172 : Budget r2318Packed 2318 r2318Den 1536 1172 439 := @join r2318Packed 2318 r2318Den 1536 768 404 56 383 r2318Part2 r2318Part3
private theorem r2318S0N2708 : Budget r2318Packed 2318 r2318Den 0 2708 535 := @join r2318Packed 2318 r2318Den 0 1536 1172 96 439 r2318S0N1536 r2318S1536N1172
theorem r2318 : (∑ j : Row, |coeff 2318 j|) ≤ 8/10^11 :=
  close_row 2318 (p:=r2318Packed) (d:=r2318Den) (b:=535) r2318Bits r2318Scale (by decide) r2318S0N2708
#print axioms r2318
end HopfSpec.MixedReport.FrozenRows.RowBatch
