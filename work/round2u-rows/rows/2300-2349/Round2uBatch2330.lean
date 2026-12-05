import Round2uBatch2330P0
import Round2uBatch2330P1
import Round2uBatch2330P2
import Round2uBatch2330P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2330S0N1536 : Budget r2330Packed 2330 r2330Den 0 1536 96 := @join r2330Packed 2330 r2330Den 0 768 768 48 48 r2330Part0 r2330Part1
private theorem r2330S1536N1172 : Budget r2330Packed 2330 r2330Den 1536 1172 487 := @join r2330Packed 2330 r2330Den 1536 768 404 49 438 r2330Part2 r2330Part3
private theorem r2330S0N2708 : Budget r2330Packed 2330 r2330Den 0 2708 583 := @join r2330Packed 2330 r2330Den 0 1536 1172 96 487 r2330S0N1536 r2330S1536N1172
theorem r2330 : (∑ j : Row, |coeff 2330 j|) ≤ 8/10^11 :=
  close_row 2330 (p:=r2330Packed) (d:=r2330Den) (b:=583) r2330Bits r2330Scale (by decide) r2330S0N2708
#print axioms r2330
end HopfSpec.MixedReport.FrozenRows.RowBatch
