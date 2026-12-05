import Round2uBatch2517P0
import Round2uBatch2517P1
import Round2uBatch2517P2
import Round2uBatch2517P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2517S0N1536 : Budget r2517Packed 2517 r2517Den 0 1536 96 := @join r2517Packed 2517 r2517Den 0 768 768 48 48 r2517Part0 r2517Part1
private theorem r2517S1536N1172 : Budget r2517Packed 2517 r2517Den 1536 1172 3286 := @join r2517Packed 2517 r2517Den 1536 768 404 48 3238 r2517Part2 r2517Part3
private theorem r2517S0N2708 : Budget r2517Packed 2517 r2517Den 0 2708 3382 := @join r2517Packed 2517 r2517Den 0 1536 1172 96 3286 r2517S0N1536 r2517S1536N1172
theorem r2517 : (∑ j : Row, |coeff 2517 j|) ≤ 8/10^11 :=
  close_row 2517 (p:=r2517Packed) (d:=r2517Den) (b:=3382) r2517Bits r2517Scale (by decide) r2517S0N2708
#print axioms r2517
end HopfSpec.MixedReport.FrozenRows.RowBatch
