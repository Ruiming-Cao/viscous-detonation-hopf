import Round2uBatch2428P0
import Round2uBatch2428P1
import Round2uBatch2428P2
import Round2uBatch2428P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2428S0N1536 : Budget r2428Packed 2428 r2428Den 0 1536 96 := @join r2428Packed 2428 r2428Den 0 768 768 48 48 r2428Part0 r2428Part1
private theorem r2428S1536N1172 : Budget r2428Packed 2428 r2428Den 1536 1172 887 := @join r2428Packed 2428 r2428Den 1536 768 404 48 839 r2428Part2 r2428Part3
private theorem r2428S0N2708 : Budget r2428Packed 2428 r2428Den 0 2708 983 := @join r2428Packed 2428 r2428Den 0 1536 1172 96 887 r2428S0N1536 r2428S1536N1172
theorem r2428 : (∑ j : Row, |coeff 2428 j|) ≤ 8/10^11 :=
  close_row 2428 (p:=r2428Packed) (d:=r2428Den) (b:=983) r2428Bits r2428Scale (by decide) r2428S0N2708
#print axioms r2428
end HopfSpec.MixedReport.FrozenRows.RowBatch
