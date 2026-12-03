import Round2uBatch0318P0
import Round2uBatch0318P1
import Round2uBatch0318P2
import Round2uBatch0318P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0318S0N1536 : Budget r0318Packed 318 r0318Den 0 1536 3718 := @join r0318Packed 318 r0318Den 0 768 768 1373 2345 r0318Part0 r0318Part1
private theorem r0318S1536N1172 : Budget r0318Packed 318 r0318Den 1536 1172 2332 := @join r0318Packed 318 r0318Den 1536 768 404 2307 25 r0318Part2 r0318Part3
private theorem r0318S0N2708 : Budget r0318Packed 318 r0318Den 0 2708 6050 := @join r0318Packed 318 r0318Den 0 1536 1172 3718 2332 r0318S0N1536 r0318S1536N1172
theorem r0318 : (∑ j : Row, |coeff 318 j|) ≤ 8/10^11 :=
  close_row 318 (p:=r0318Packed) (d:=r0318Den) (b:=6050) r0318Bits r0318Scale (by decide) r0318S0N2708
#print axioms r0318
end HopfSpec.MixedReport.FrozenRows.RowBatch
