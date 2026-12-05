import Round2uBatch1263P0
import Round2uBatch1263P1
import Round2uBatch1263P2
import Round2uBatch1263P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1263S0N1536 : Budget r1263Packed 1263 r1263Den 0 1536 388 := @join r1263Packed 1263 r1263Den 0 768 768 48 340 r1263Part0 r1263Part1
private theorem r1263S1536N1172 : Budget r1263Packed 1263 r1263Den 1536 1172 804 := @join r1263Packed 1263 r1263Den 1536 768 404 779 25 r1263Part2 r1263Part3
private theorem r1263S0N2708 : Budget r1263Packed 1263 r1263Den 0 2708 1192 := @join r1263Packed 1263 r1263Den 0 1536 1172 388 804 r1263S0N1536 r1263S1536N1172
theorem r1263 : (∑ j : Row, |coeff 1263 j|) ≤ 8/10^11 :=
  close_row 1263 (p:=r1263Packed) (d:=r1263Den) (b:=1192) r1263Bits r1263Scale (by decide) r1263S0N2708
#print axioms r1263
end HopfSpec.MixedReport.FrozenRows.RowBatch
