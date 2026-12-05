import Round2uBatch2364P0
import Round2uBatch2364P1
import Round2uBatch2364P2
import Round2uBatch2364P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2364S0N1536 : Budget r2364Packed 2364 r2364Den 0 1536 96 := @join r2364Packed 2364 r2364Den 0 768 768 48 48 r2364Part0 r2364Part1
private theorem r2364S1536N1172 : Budget r2364Packed 2364 r2364Den 1536 1172 253 := @join r2364Packed 2364 r2364Den 1536 768 404 48 205 r2364Part2 r2364Part3
private theorem r2364S0N2708 : Budget r2364Packed 2364 r2364Den 0 2708 349 := @join r2364Packed 2364 r2364Den 0 1536 1172 96 253 r2364S0N1536 r2364S1536N1172
theorem r2364 : (∑ j : Row, |coeff 2364 j|) ≤ 8/10^11 :=
  close_row 2364 (p:=r2364Packed) (d:=r2364Den) (b:=349) r2364Bits r2364Scale (by decide) r2364S0N2708
#print axioms r2364
end HopfSpec.MixedReport.FrozenRows.RowBatch
