import Round2uBatch2244P0
import Round2uBatch2244P1
import Round2uBatch2244P2
import Round2uBatch2244P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2244S0N1536 : Budget r2244Packed 2244 r2244Den 0 1536 96 := @join r2244Packed 2244 r2244Den 0 768 768 48 48 r2244Part0 r2244Part1
private theorem r2244S1536N1172 : Budget r2244Packed 2244 r2244Den 1536 1172 110 := @join r2244Packed 2244 r2244Den 1536 768 404 81 29 r2244Part2 r2244Part3
private theorem r2244S0N2708 : Budget r2244Packed 2244 r2244Den 0 2708 206 := @join r2244Packed 2244 r2244Den 0 1536 1172 96 110 r2244S0N1536 r2244S1536N1172
theorem r2244 : (∑ j : Row, |coeff 2244 j|) ≤ 8/10^11 :=
  close_row 2244 (p:=r2244Packed) (d:=r2244Den) (b:=206) r2244Bits r2244Scale (by decide) r2244S0N2708
#print axioms r2244
end HopfSpec.MixedReport.FrozenRows.RowBatch
