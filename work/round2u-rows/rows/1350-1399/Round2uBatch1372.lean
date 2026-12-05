import Round2uBatch1372P0
import Round2uBatch1372P1
import Round2uBatch1372P2
import Round2uBatch1372P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1372S0N1536 : Budget r1372Packed 1372 r1372Den 0 1536 242 := @join r1372Packed 1372 r1372Den 0 768 768 48 194 r1372Part0 r1372Part1
private theorem r1372S1536N1172 : Budget r1372Packed 1372 r1372Den 1536 1172 615 := @join r1372Packed 1372 r1372Den 1536 768 404 590 25 r1372Part2 r1372Part3
private theorem r1372S0N2708 : Budget r1372Packed 1372 r1372Den 0 2708 857 := @join r1372Packed 1372 r1372Den 0 1536 1172 242 615 r1372S0N1536 r1372S1536N1172
theorem r1372 : (∑ j : Row, |coeff 1372 j|) ≤ 8/10^11 :=
  close_row 1372 (p:=r1372Packed) (d:=r1372Den) (b:=857) r1372Bits r1372Scale (by decide) r1372S0N2708
#print axioms r1372
end HopfSpec.MixedReport.FrozenRows.RowBatch
