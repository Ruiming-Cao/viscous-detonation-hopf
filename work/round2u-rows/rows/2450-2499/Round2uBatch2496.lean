import Round2uBatch2496P0
import Round2uBatch2496P1
import Round2uBatch2496P2
import Round2uBatch2496P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2496S0N1536 : Budget r2496Packed 2496 r2496Den 0 1536 96 := @join r2496Packed 2496 r2496Den 0 768 768 48 48 r2496Part0 r2496Part1
private theorem r2496S1536N1172 : Budget r2496Packed 2496 r2496Den 1536 1172 1285 := @join r2496Packed 2496 r2496Den 1536 768 404 48 1237 r2496Part2 r2496Part3
private theorem r2496S0N2708 : Budget r2496Packed 2496 r2496Den 0 2708 1381 := @join r2496Packed 2496 r2496Den 0 1536 1172 96 1285 r2496S0N1536 r2496S1536N1172
theorem r2496 : (∑ j : Row, |coeff 2496 j|) ≤ 8/10^11 :=
  close_row 2496 (p:=r2496Packed) (d:=r2496Den) (b:=1381) r2496Bits r2496Scale (by decide) r2496S0N2708
#print axioms r2496
end HopfSpec.MixedReport.FrozenRows.RowBatch
