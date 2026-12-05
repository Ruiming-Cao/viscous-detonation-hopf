import Round2uBatch2025P0
import Round2uBatch2025P1
import Round2uBatch2025P2
import Round2uBatch2025P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2025S0N1536 : Budget r2025Packed 2025 r2025Den 0 1536 96 := @join r2025Packed 2025 r2025Den 0 768 768 48 48 r2025Part0 r2025Part1
private theorem r2025S1536N1172 : Budget r2025Packed 2025 r2025Den 1536 1172 462 := @join r2025Packed 2025 r2025Den 1536 768 404 437 25 r2025Part2 r2025Part3
private theorem r2025S0N2708 : Budget r2025Packed 2025 r2025Den 0 2708 558 := @join r2025Packed 2025 r2025Den 0 1536 1172 96 462 r2025S0N1536 r2025S1536N1172
theorem r2025 : (∑ j : Row, |coeff 2025 j|) ≤ 8/10^11 :=
  close_row 2025 (p:=r2025Packed) (d:=r2025Den) (b:=558) r2025Bits r2025Scale (by decide) r2025S0N2708
#print axioms r2025
end HopfSpec.MixedReport.FrozenRows.RowBatch
