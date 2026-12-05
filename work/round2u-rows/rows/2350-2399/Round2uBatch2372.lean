import Round2uBatch2372P0
import Round2uBatch2372P1
import Round2uBatch2372P2
import Round2uBatch2372P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2372S0N1536 : Budget r2372Packed 2372 r2372Den 0 1536 96 := @join r2372Packed 2372 r2372Den 0 768 768 48 48 r2372Part0 r2372Part1
private theorem r2372S1536N1172 : Budget r2372Packed 2372 r2372Den 1536 1172 311 := @join r2372Packed 2372 r2372Den 1536 768 404 48 263 r2372Part2 r2372Part3
private theorem r2372S0N2708 : Budget r2372Packed 2372 r2372Den 0 2708 407 := @join r2372Packed 2372 r2372Den 0 1536 1172 96 311 r2372S0N1536 r2372S1536N1172
theorem r2372 : (∑ j : Row, |coeff 2372 j|) ≤ 8/10^11 :=
  close_row 2372 (p:=r2372Packed) (d:=r2372Den) (b:=407) r2372Bits r2372Scale (by decide) r2372S0N2708
#print axioms r2372
end HopfSpec.MixedReport.FrozenRows.RowBatch
