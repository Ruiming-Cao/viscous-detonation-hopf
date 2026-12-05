import Round2uBatch2685P0
import Round2uBatch2685P1
import Round2uBatch2685P2
import Round2uBatch2685P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2685S0N1536 : Budget r2685Packed 2685 r2685Den 0 1536 96 := @join r2685Packed 2685 r2685Den 0 768 768 48 48 r2685Part0 r2685Part1
private theorem r2685S1536N1172 : Budget r2685Packed 2685 r2685Den 1536 1172 1069 := @join r2685Packed 2685 r2685Den 1536 768 404 48 1021 r2685Part2 r2685Part3
private theorem r2685S0N2708 : Budget r2685Packed 2685 r2685Den 0 2708 1165 := @join r2685Packed 2685 r2685Den 0 1536 1172 96 1069 r2685S0N1536 r2685S1536N1172
theorem r2685 : (∑ j : Row, |coeff 2685 j|) ≤ 8/10^11 :=
  close_row 2685 (p:=r2685Packed) (d:=r2685Den) (b:=1165) r2685Bits r2685Scale (by decide) r2685S0N2708
#print axioms r2685
end HopfSpec.MixedReport.FrozenRows.RowBatch
