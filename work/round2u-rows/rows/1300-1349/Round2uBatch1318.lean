import Round2uBatch1318P0
import Round2uBatch1318P1
import Round2uBatch1318P2
import Round2uBatch1318P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1318S0N1536 : Budget r1318Packed 1318 r1318Den 0 1536 792 := @join r1318Packed 1318 r1318Den 0 768 768 48 744 r1318Part0 r1318Part1
private theorem r1318S1536N1172 : Budget r1318Packed 1318 r1318Den 1536 1172 2340 := @join r1318Packed 1318 r1318Den 1536 768 404 2314 26 r1318Part2 r1318Part3
private theorem r1318S0N2708 : Budget r1318Packed 1318 r1318Den 0 2708 3132 := @join r1318Packed 1318 r1318Den 0 1536 1172 792 2340 r1318S0N1536 r1318S1536N1172
theorem r1318 : (∑ j : Row, |coeff 1318 j|) ≤ 8/10^11 :=
  close_row 1318 (p:=r1318Packed) (d:=r1318Den) (b:=3132) r1318Bits r1318Scale (by decide) r1318S0N2708
#print axioms r1318
end HopfSpec.MixedReport.FrozenRows.RowBatch
